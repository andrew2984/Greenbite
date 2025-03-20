using Bridge.Models;
using Bridge.Repositories.Contracts;
using Bridge.Services;
using Microsoft.AspNetCore.Components.Forms;
using Microsoft.JSInterop;

namespace Bridge.ViewModels.Configurations
{
    public class EmailTemplatesConfigViewModel
    {
        private PropertyRetrieverService _propService;
        private EmailControllerService _emailControllerService;
        private EmailHandlerService _emailHandlerService;
        private IEmailTemplateRepository _repo;
        public EmailTemplatesConfigViewModel(PropertyRetrieverService propService,
            EmailControllerService emailControllerService,
            EmailHandlerService emailHandlerService,
            IEmailTemplateRepository repo) 
        {
            _propService = propService;
            _emailControllerService = emailControllerService;
            _emailHandlerService = emailHandlerService;
            _repo = repo;
        }

        public async Task<List<EmailTemplateModel>> PopulateEmailTemplates()
        {
            var help = await _repo.GetEmailTemplates();

            return help;
        }

        public async Task<EmailInfo> GenerateEmail(EmailTemplateModel template, IJSRuntime Js)
        {
            var emailInfo = new EmailInfo()
            {
                EmailTemplateModel = template,
                FieldSubstitutionContext = new WorkloadItem()
            };
            return await _emailHandlerService.GenerateEmail(emailInfo, Js);
        }

        public List<string> GetKeywords(string type = "FOR")
        {
            var result = new List<string>();

            switch (type)
            {
                case "FOR":
                    result = _propService.GetObjectPropNames(new WorkloadItem());
                    break;
            }

            return result;
        }

        public async Task<byte[]> AttachmentChanged(IBrowserFile file, int size)
        {
            var bytes = await _emailControllerService.ReadBytes(file, size);
            return bytes;
        }

        public async Task CreateEmailTemplate(EmailTemplateModel template)
        {
            await _repo.CreateEmailTemplate(template);
        }

        public async Task UpdateEmailTemplate(EmailTemplateModel template)
        {
            await _repo.UpdateEmailTemplate(template);
        }

        public async Task DeleteEmailTemplate(int emailTemplateModelId)
        {
            await _repo.DeleteEmailTemplate(emailTemplateModelId);
        }
    }
}
