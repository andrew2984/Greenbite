using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels.Configurations
{
    public class DepartmentsViewModel
    {
        IDepartmentRepository repo;
        IWorkloadRepository workloadRepository;

        private List<WorkloadItem> workloadItems;

        public DepartmentsViewModel(IDepartmentRepository repo, IWorkloadRepository workloadRepository)
        {
            this.repo = repo;
            this.workloadRepository = workloadRepository;
        }

        public async Task<List<Department>> GetDepartments()
        {
            return await repo.GetAllDepartments();
        }

        public async Task SetWorkloadItems()
        {
            workloadItems = await workloadRepository.GetWorkloadItems();
        }

        public async Task UpdateDepartment(Department department)
        {
            await repo.UpdateDepartment(department);
        }

        public async Task AddDepartment(Department department)
        {
            await repo.CreateDepartment(department);
        }

        public async Task DeleteDepartment(int departmentId)
        {
            await repo.DeleteDepartment(departmentId);
        }

        public int GetCount(string depNumber)
        {
            var result = workloadItems.Count(x => x.DepartmentNumber == depNumber);
            return result;
        }
    }
}
