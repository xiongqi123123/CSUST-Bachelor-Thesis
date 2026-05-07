use Cwd qw(abs_path);
use File::Basename qw(dirname);

my $project_dir = dirname(abs_path(__FILE__));
my $output_dir = "$project_dir/output";

$out_dir = $output_dir;
$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$bibtex_use = 2;

# Some editors run `latexmk -pdf`, which normally forces pdflatex.
# Route that command through XeLaTeX as well, because this template uses fontspec.
$pdflatex = 'xelatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
