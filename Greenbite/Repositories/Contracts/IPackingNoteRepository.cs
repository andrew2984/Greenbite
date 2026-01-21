using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IPackingNoteRepository
    {
        public Task CreatePackingNote(PackingNote packingNote);
        public Task<List<PackingNote>> GetAllPackingNotes();
    }
}
