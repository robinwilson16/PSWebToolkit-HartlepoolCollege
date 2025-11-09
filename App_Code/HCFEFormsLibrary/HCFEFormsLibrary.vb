Imports Microsoft.VisualBasic
Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration
Imports System.IO
Imports System.Net
Imports System.Web.Script.Serialization
Imports System.Security.Cryptography
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary
Imports System.Reflection
Imports jSignature.Tools
Imports Svg
Imports System.Drawing.Imaging
Imports System.Collections.Generic
Imports System.Linq

Namespace HartlepoolCollege

    Public Class HCFEFormsLibrary

        ''' <summary>
        ''' Formats a specified student number without the S and any spaces, which the user may enter
        ''' </summary>
        ''' <param name="strRefNo">Input Reference Number</param>
        ''' <returns>e.g. s123456 > 123456</returns>
        Public Shared Function FormatStudentNumber(ByVal strRefNo As String) As String

            Dim strFormattedRefNo As String = strRefNo

            'Remove any spaces & s characters from RefNo
            strFormattedRefNo = Replace(strFormattedRefNo, " ", "")
            strFormattedRefNo = Replace(strFormattedRefNo, "s", "")

            Return strFormattedRefNo
        End Function

        ''' <summary>
        ''' Returns jSignature string value as image file in Byte()
        ''' </summary>
        ''' <param name="strSignatureValue">Input jSignature String</param>
        ''' <returns></returns>
        Public Shared Function GenerateSignatureBytesFromString(ByVal strSignatureValue As String) As Byte()

            If Len(strSignatureValue) > 0 Then
                Dim output As String = Replace(strSignatureValue, "image/jsignature;base30,", "")
                Dim base30Converter As New Base30Converter()
                Dim arrBase30Data As Integer()()() = base30Converter.GetData(output)
                Dim strSVG As String = SVGConverter.ToSVG(arrBase30Data)

                'first convert it to SVG
                Dim mySVG As SvgDocument
                Dim newStream As New MemoryStream(ASCIIEncoding.[Default].GetBytes(strSVG))

                mySVG = SvgDocument.Open(Of SvgDocument)(newStream, Nothing)

                Dim tempStream As New MemoryStream()
                mySVG.Draw().Save(tempStream, ImageFormat.Png)
                Dim arrImageSS As Byte() = tempStream.GetBuffer
                tempStream.Close()

                Return arrImageSS
            Else
                Return Nothing
            End If

        End Function


    End Class

End Namespace