Imports System.Collections.Generic
Imports System.Reflection
Imports Microsoft.VisualBasic

Namespace HartlepoolCollege

    Partial Public Class HCFEFormsLibrary

        Public Class BaseFormData

            ''' <summary>
            ''' Generates a List containing all property names. Only generates if the property value is not nothing.
            ''' </summary>
            ''' <returns>List (Of String) containing property names</returns>
            Protected Function GenerateColumnList() As List(Of String)
                'Generates the list of properties in the class (used for Column Names in the SQL insert)
                Dim lstColumns As New List(Of String)
                Dim piPropertyInfo As PropertyInfo() = Me.GetType.GetProperties()

                For Each prop As PropertyInfo In piPropertyInfo
                    If prop.GetValue(Me, Nothing) IsNot Nothing AndAlso Not Left(prop.Name.ToLower(), 2) = "x_" Then
                        lstColumns.Add(prop.Name)
                    End If

                Next

                Return lstColumns
            End Function

            ''' <summary>
            ''' Generates a List containing the data from the properties. Index must line up with output of GenerateColumList
            ''' </summary>
            ''' <returns>List(Of String) containing property data</returns>
            Protected Function GeneratePropertyData() As List(Of Object)

                Dim lstData As New List(Of Object)
                Dim piPropertyInfo As PropertyInfo() = Me.GetType.GetProperties()

                For Each prop As PropertyInfo In piPropertyInfo
                    If prop.GetValue(Me, Nothing) IsNot Nothing AndAlso Not Left(prop.Name.ToLower(), 2) = "x_" Then
                        lstData.Add(prop.GetValue(Me, Nothing))
                    End If
                Next

                Return lstData

            End Function

        End Class

    End Class

End Namespace