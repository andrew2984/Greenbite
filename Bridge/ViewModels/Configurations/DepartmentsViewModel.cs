using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels.Configurations
{
    public class DepartmentsViewModel
    {
        IDepartmentRepository repo;

        public DepartmentsViewModel(IDepartmentRepository repo)
        {
            this.repo = repo;
        }

        public async Task<List<Department>> GetDepartments()
        {
            return await repo.GetAllDepartments();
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
    }
}
