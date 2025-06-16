using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class DepartmentRepository(IDepartmentData departmentData) : IDepartmentRepository
    {
        public async Task CreateDepartment(Department department) => await departmentData.CreateDepartment(department);
        public async Task<List<Department>> GetAllDepartments() => await departmentData.GetAllDepartments();
        public async Task UpdateDepartment(Department department) => await departmentData.UpdateDepartment(department);
        public async Task DeleteDepartment(int departmentId) => await departmentData.DeleteDepartment(departmentId);
    }
}
