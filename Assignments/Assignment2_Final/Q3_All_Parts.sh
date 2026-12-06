# Note: As an .sh file, this will not run. This is simply to show all of the code that I used for this question response.

cd "/scratch/marquezlab/BIOL2214/"

# This is not necessary, but was used to confirm that the folder contents were as expected
ls -lh

# Make new directory for this assignment
mkdir Alexei_Clark_A2

# Navigate within the folder
cd Alexei_Clark_A2

# Put every line into accessions variable
accessions=$(cat /scratch/marquezlab/BIOL2214/SampleList.txt)

# Loop each accession number
for sample in $accessions; do
  export sample
  sbatch \
    --account=biol2214 \
    --job-name="$sample" \
    --cpus-per-task=2 \
    --mem=8G \
    --time=1:00:00 \
    /scratch/marquezlab/BIOL2214/download_clean_qc.sh
done 