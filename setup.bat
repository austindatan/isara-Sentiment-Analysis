@echo off
REM =============================================
REM  ISARA Sentiment Analysis – Setup Script
REM  Run this ONCE from your normal terminal.
REM  Uses Python 3.10 (pyenv)
REM =============================================

set PYTHON=C:\Users\austi\.pyenv\pyenv-win\versions\3.10.0\python.exe

echo Installing required packages...
%PYTHON% -m pip install --upgrade pip
%PYTHON% -m pip install vaderSentiment textblob afinn nltk matplotlib seaborn nbconvert jupyter ipykernel

echo.
echo Downloading NLTK data...
%PYTHON% -c "import nltk; nltk.download('punkt'); nltk.download('punkt_tab'); nltk.download('stopwords'); nltk.download('wordnet'); nltk.download('omw-1.4')"

echo.
echo Downloading TextBlob corpora...
%PYTHON% -m textblob.download_corpora

echo.
echo Installing Jupyter kernel for Python 3.10...
%PYTHON% -m ipykernel install --user --name python3-sentanalysis --display-name "Python 3.10 (SentAnalysis)"

echo.
echo =============================================
echo  Setup complete! Now run:
echo  jupyter notebook
echo  and open the notebooks\ folder.
echo =============================================
pause
