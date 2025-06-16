using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IDepartmentRepository
    {
        public Task CreateDepartment(Department department);
        public Task<List<Department>> GetAllDepartments();
        public Task UpdateDepartment(Department department);
        public Task DeleteDepartment(int departmentId);
    }
}
