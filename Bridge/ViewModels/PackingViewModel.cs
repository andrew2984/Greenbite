using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Repositories.Contracts;
using Microsoft.IdentityModel.Tokens;
using System.Text;

namespace Bridge.ViewModels
{
    public class PackingViewModel
    {
        public List<PackingNote> PackingNotes { get; set; } = new();
        public IPackingNoteRepository packingRepo { get; set; }
        public int NextNoteId { get; set; }

        public PackingViewModel(IPackingNoteRepository packingRepo)
        {
            this.packingRepo = packingRepo;
        }

        public async Task PopulatePackingNotes()
        {
            PackingNotes = await packingRepo.GetAllPackingNotes();
            NextNoteId = PackingNotes
                .Max(x => x.PackingNoteId) + 1;
        }

        public async Task CreatePackingNote(PackingNote packingNote)
        {
            await packingRepo.CreatePackingNote(packingNote);
        }

        public string GetPackingDescription(PackingNote packingNote)
        {
            StringBuilder sb = new StringBuilder();

            if (!packingNote.IsBearley)
                sb.Append("UKAS Calibration please, ");

            if (!packingNote.TENumbers.IsNullOrEmpty())
            {
                foreach (var te in packingNote.TENumbers)
                {
                    sb.Append($"{te}, ");
                }

                sb.Remove(sb.Length - 2, 2);
            }


            return sb.ToString();
        }
    }
}
