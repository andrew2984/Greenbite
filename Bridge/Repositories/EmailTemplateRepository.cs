using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class EmailTemplateRepository(IEmailTemplateData data) : IEmailTemplateRepository
    {
        public Task CreateEmailTemplate(EmailTemplateModel emailTemplateModel) => data.CreateEmailTemplate(emailTemplateModel);

        public Task<List<EmailTemplateModel>> GetEmailTemplates() => data.GetAllEmailTemplates();

        public Task UpdateEmailTemplate(EmailTemplateModel emailTemplateModel) => data.UpdateEmailTemplate(emailTemplateModel);

        public Task DeleteEmailTemplate(int emailTemplateModelId) => data.DeleteEmailTemplate(emailTemplateModelId);
    }
}
