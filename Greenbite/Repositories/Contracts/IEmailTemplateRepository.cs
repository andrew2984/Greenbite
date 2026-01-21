using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IEmailTemplateRepository
    {
        public Task CreateEmailTemplate(EmailTemplateModel emailTemplateModel);
        public Task UpdateEmailTemplate(EmailTemplateModel emailTemplateModel);
        public Task<List<EmailTemplateModel>> GetEmailTemplates();
        public Task DeleteEmailTemplate(int emailTemplateModelId);
    }
}
