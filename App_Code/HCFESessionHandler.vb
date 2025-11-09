Option Explicit On
Option Strict On

Imports System.Web.SessionState

Namespace HartlepoolCollege

    ''' <summary>
    ''' Helper class which encapsulates the details of session variables in a central place.
    ''' </summary>
    Public NotInheritable Class HCFESessionHandler

        ' List of constants which are used to name the HttpContext session variables.

        Private Const OfferingDataTableKey As String = "OfferingDataTable"
        Private Const AcademicYearDataTableKey As String = "AcademicYearDataTable"
        Private Const AgeOn31AugKey As String = "AgeOn31Aug"
        Private Const IsWBLOfferingKey As String = "IsWBLOffering"
        Private Const IsHEOfferingKey As String = "IsHEOffering"
        Private Const AcademicYearIDKey As String = "AcademicYearID"
        Private Const UploadedLRSVerificationKey As String = "UploadedLRSVerfication"
        Private Const UploadedGCSEResultsKey As String = "UploadedGCSEResults"
        Private Const UploadedSettledStatusEvidenceKey As String = "UploadedSettledStatusEvidence"
        Private Const MedDecCompletedKey As String = "MedDecCompleted"
        Private Const OfferingCodeKey As String = "OfferingCode"


        Private Sub New()
        End Sub

        ''' <summary>
        '''    Returns the current Session object, if any.
        ''' </summary>
        Private Shared ReadOnly Property Session As HttpSessionState
            Get
                Return HttpContext.Current.Session
            End Get
        End Property

        ''' <summary>
        '''    Returns True if a valid Session object exists.
        ''' </summary>
        Public Shared ReadOnly Property Exists() As Boolean
            Get
                Return Session IsNot Nothing
            End Get
        End Property

        ''' <summary>
        '''     OfferingDataTable information to be stored in session
        ''' </summary>
        Public Shared Property OfferingDataTable As OfferingDataTable
            Get
                Return DirectCast(Session(OfferingDataTableKey), OfferingDataTable)
            End Get
            Set(ByVal value As OfferingDataTable)
                Session(OfferingDataTableKey) = value
            End Set
        End Property

        ''' <summary>
        '''     AcademicYearDataTable info stored in session
        ''' </summary>
        ''' <returns></returns>
        Public Shared Property AcademicYearDataTable As AcademicYearDataTable
            Get
                Return DirectCast(Session(AcademicYearDataTableKey), AcademicYearDataTable)
            End Get
            Set(ByVal value As AcademicYearDataTable)
                Session(AcademicYearDataTableKey) = value
            End Set
        End Property

        Public Shared Property AgeOn31Aug As Integer
            Get
                Return DirectCast(Session(AgeOn31AugKey), Integer)
            End Get
            Set(ByVal value As Integer)
                Session(AgeOn31AugKey) = value
            End Set
        End Property

        Public Shared Property IsWBLOffering As Boolean
            Get
                Return DirectCast(Session(IsWBLOfferingKey), Boolean)
            End Get
            Set(ByVal value As Boolean)
                Session(IsWBLOfferingKey) = value
            End Set
        End Property

        Public Shared Property IsHEOffering As Boolean
            Get
                Return DirectCast(Session(IsHEOfferingKey), Boolean)
            End Get
            Set(value As Boolean)
                Session(IsHEOfferingKey) = value
            End Set
        End Property

        Public Shared Property AcademicYearID As String
            Get
                Return DirectCast(Session(AcademicYearIDKey), String)
            End Get
            Set(ByVal value As String)
                Session(AcademicYearIDKey) = value
            End Set
        End Property

        Public Shared Property OfferingCode As String
            Get
                Return DirectCast(Session(OfferingCodeKey), String)
            End Get
            Set(ByVal value As String)
                Session(OfferingCodeKey) = value
            End Set
        End Property

        Public Shared Property UploadedLRSVerification As Boolean
            Get
                If Session(UploadedLRSVerificationKey) IsNot Nothing Then
                    Return DirectCast(Session(UploadedLRSVerificationKey), Boolean)
                Else
                    Return False
                End If

            End Get
            Set(value As Boolean)
                Session(UploadedLRSVerificationKey) = value
            End Set
        End Property

        Public Shared Property UploadedGCSEResults As Boolean
            Get
                If Session(UploadedGCSEResultsKey) IsNot Nothing Then
                    Return DirectCast(Session(UploadedGCSEResultsKey), Boolean)
                Else
                    Return False
                End If

            End Get
            Set(value As Boolean)
                Session(UploadedGCSEResultsKey) = value
            End Set
        End Property

        Public Shared Property MedDecCompleted As Boolean
            Get
                If Session(MedDecCompletedKey) IsNot Nothing Then
                    Return DirectCast(Session(MedDecCompletedKey), Boolean)
                Else
                    Return False
                End If
            End Get
            Set(value As Boolean)
                Session(MedDecCompletedKey) = value
            End Set
        End Property

        Public Shared Property UploadedSettledStatusEvidence As Boolean
            Get
                If Session(UploadedSettledStatusEvidenceKey) IsNot Nothing Then
                    Return DirectCast(Session(UploadedSettledStatusEvidenceKey), Boolean)
                Else
                    Return False
                End If
            End Get
            Set(value As Boolean)
                Session(UploadedSettledStatusEvidenceKey) = value
            End Set
        End Property

    End Class

End Namespace

