using System.Text;
using MimeKit;
using System.IO;
using MimeKit.Utils;
using Microsoft.JSInterop;
using HtmlAgilityPack;
using Bridge.Models;
using System.Web;

namespace Bridge.Services
{
    //[System.Runtime.Versioning.SupportedOSPlatform("windows")]
    public class EmailHandlerService
    {
        private EmailInfo _emailInfo;
        PropertyRetrieverService _propService;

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
            foreach (var sub in _emailInfo.FieldSubstitutionContext)
            {
                var subDict = _propService.GetObjectPropsDict(sub);

                foreach (var pair in subDict)
                {
                    email = email.Replace(HttpUtility.HtmlEncode(pair.Key), HttpUtility.HtmlEncode(pair.Value));
                }
            }


            return email.ToString();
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
    }
}
