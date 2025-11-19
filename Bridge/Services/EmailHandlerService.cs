using Bridge.Models;
using HtmlAgilityPack;
using Microsoft.JSInterop;
using MimeKit;
using MimeKit.Utils;
using System.Collections;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using static Org.BouncyCastle.Math.EC.ECCurve;

namespace Bridge.Services
{
    //[System.Runtime.Versioning.SupportedOSPlatform("windows")]
    public class EmailHandlerService
    {
        private EmailInfo _emailInfo;
        PropertyRetrieverService _propService;

        private readonly int _port = 25;
        private readonly string _provider = "smtp.gb010.itgr.net";
        private readonly string _userName = "";
        private readonly string _password = "";

        private bool _isHtml = false;
        private string _sender = "";
        private List<string> _ccRecipients = [];
        private List<string> _recipients = [];

        public EmailHandlerService(PropertyRetrieverService propService)
        {
            _propService = propService;
        }

        public async Task<EmailInfo> GenerateEmail(EmailInfo emailInfo, IJSRuntime Js)
        {
            try
            {
                _emailInfo = emailInfo;
                StringBuilder email = new StringBuilder(_emailInfo.EmailTemplateModel.Content);
                _emailInfo.EmailTemplateModel.Content = GenerateFields(email);
                return await CreateEmailReportNew(Js);
            }
            catch (Exception ex)
            {
                return new EmailInfo() { Error = ex.Message };
            }
        }

        /*private List<string> FindImages(string fileName)
        {
            return Directory.GetFiles(_configuration["Email:EmailImages"], $"*{fileName}.png", SearchOption.TopDirectoryOnly).ToList();  // Retrieve images that belongs to selected template
        }*/

        private string GenerateFields(StringBuilder email)
        {
            List<IEnumerable<object>> enumerables = new();

            foreach (var sub in _emailInfo.FieldSubstitutionContext)
            {
                if (sub is IEnumerable enumerable && sub is not string)
                {
                    enumerables.Add((IEnumerable<object>)enumerable);
                }
                else
                {
                    var subDict = _propService.GetObjectPropsDict(sub);

                    foreach (var pair in subDict)
                    {
                        email = email.Replace(HttpUtility.HtmlEncode(pair.Key), HttpUtility.HtmlEncode(pair.Value));
                    }
                }

            }

            List<string> repeatSections = new();

            string repeatStart = @"<p>[REPEAT]</p><p>{</p>";
            string repeatStartPattern = @"<p>\[REPEAT\]<\/p><p>{<\/p>";
            string repeatEnd = @"<p>}</p>";
            string repeatEndPattern = @"<p>}<\/p>";
            string pattern = @$"({repeatStartPattern})(.*?)({repeatEndPattern})";

            string[] strArr = Regex.Split(email.ToString(), pattern);
            bool repeatStarted = false;
            for (int i = 0; i < strArr.Length; i++)
            {
                var section = strArr[i];

                if (section == repeatStart)
                {
                    repeatStarted = true;
                    continue;
                }
                else if (section == repeatEnd)
                {
                    repeatStarted = false;
                }

                // If within the [REPEAT] section
                if (repeatStarted && strArr.ElementAtOrDefault(i+1) == repeatEnd)
                {
                    var stringToRepeat = section;
                    
                    foreach (var enumerable in enumerables)
                    {
                        bool substituted = false;

                        for (int j = 0; j < enumerable.Count(); j++) 
                        {
                            var sub = enumerable.ElementAt(j);

                            var subDict = _propService.GetObjectPropsDict(sub);

                            foreach (var pair in subDict)
                            {
                                if (section.Contains(HttpUtility.HtmlEncode(pair.Key)))
                                {
                                    section = section.Replace(HttpUtility.HtmlEncode(pair.Key), HttpUtility.HtmlEncode(pair.Value));
                                    substituted = true;
                                }
                            }

                            if (substituted && enumerable.Count() > j + 1)
                            {
                                section += stringToRepeat;
                            }
                            else
                            {
                                break;
                            }
                        }

                        if (substituted)
                        {
                            strArr[i] = section;
                        }
                    }
                }
            }

            strArr = strArr
                .Where(x => x != repeatStart && x != repeatEnd)
                .ToArray();

            var result = string.Join("", strArr);

            return result;
        }

        private async Task<EmailInfo> CreateEmailReportNew(IJSRuntime Js)
        {
            var message = new MimeMessage();

            if (_emailInfo.Recipients != null && _emailInfo.Recipients.Count > 0)
            {
                foreach (var recipient in _emailInfo.Recipients)
                {
                    var mailAddress = new MailboxAddress(recipient, recipient);
                    message.To.Add(mailAddress);
                }
            }

            message.Subject = _emailInfo.EmailTemplateModel.Subject;

            var builder = new BodyBuilder();
            builder.HtmlBody = _emailInfo.EmailTemplateModel.Content ?? "";

            if (_emailInfo.EmailTemplateModel.Attachments != null && _emailInfo.EmailTemplateModel.Attachments.Count > 0)
            {
                foreach (var attachment in _emailInfo.EmailTemplateModel.Attachments)
                {
                    builder.Attachments.Add(attachment.Filename, attachment.BinaryContent);
                }
            }

            message.Body = builder.ToMessageBody();

            if (Js != null)
            {
                using (var stream = new MemoryStream())
                {
                    message.WriteTo(stream);
                    var byteArray = stream.ToArray();

                    var fileName = $"{_emailInfo.EmailTemplateModel.TemplateName}.eml";

                    using (var streamRef = new DotNetStreamReference(stream: new MemoryStream()))
                    {
                        await Js.InvokeVoidAsync("downloadFile", fileName, ".eml", byteArray);
                    }
                }
            }
            return _emailInfo;
        }

        public async Task SendEmailNotification(string? senderName, string subject, string content, IEnumerable<string> recipientEmails, bool isHTML = false, string? senderEmail = null)
        {
            var emailInfo = new EmailNotificationInfo()
            {
                SenderTitle = senderName ?? string.Empty,
                SenderEmail = senderEmail,
                Recipients = recipientEmails.ToList(),
                Subject = subject,
                Body = content,
                IsHTML = isHTML
            };
            await SendEmailNotification(emailInfo);
        }

        public async Task SendEmailNotification(EmailNotificationInfo emailInfo)
        {
            try
            {
                if (emailInfo.Recipients.Count == 0)
                {
                    throw new InvalidOperationException("Email recipient is not set. " +
                        "Please either call '.SetRecipient()' or configure a default recipient " +
                        "in your appsettings.json and pass this into the constructor. Default value should" +
                        "be located at 'EmailSenderConfiguration:DefaultRecipient' within your appsettings.");
                }

                MailMessage mail = new MailMessage();
                using var client = new SmtpClient(_provider, _port);
                mail.From = new MailAddress(emailInfo.SenderEmail ?? "andrew.ma@tuvsud.com");
                for (var i = 0; i <= emailInfo.Recipients.Count - 1; i++)
                    mail.To.Add(emailInfo.Recipients[i]);
                for (var i = 0; i < _ccRecipients.Count; i++)
                    mail.CC.Add(_ccRecipients[i]);
                mail.Subject = emailInfo.Subject;
                mail.Body = emailInfo.Body;
                mail.IsBodyHtml = emailInfo.IsHTML;
                client.Credentials = new NetworkCredential(_userName, _password);
                client.EnableSsl = false;
                await client.SendMailAsync(mail);

                _ccRecipients.Clear();
            }
            catch (Exception)
            {
                throw;
            }
            _ccRecipients.Clear();
        }
    }
}
