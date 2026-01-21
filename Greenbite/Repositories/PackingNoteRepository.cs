using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class PackingNoteRepository(IPackingNoteData data) : IPackingNoteRepository
    {
        public async Task CreatePackingNote(PackingNote packingNote) => await data.CreatePackingNote(packingNote);
        public async Task<List<PackingNote>> GetAllPackingNotes() => await data.GetAllPackingNotes();
    }
}
