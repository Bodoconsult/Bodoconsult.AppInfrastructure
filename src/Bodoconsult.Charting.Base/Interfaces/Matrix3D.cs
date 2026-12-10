// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Diagnostics;
using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// 3D matrix
/// </summary>
/// <remarks>
/// Constructor that sets matrix's initial values.
/// </remarks>
/// <param name="m11">Value of the (1,1) field of the new matrix.</param>
/// <param name="m12">Value of the (1,2) field of the new matrix.</param>
/// <param name="m13">Value of the (1,3) field of the new matrix.</param>
/// <param name="m14">Value of the (1,4) field of the new matrix.</param>
/// <param name="m21">Value of the (2,1) field of the new matrix.</param>
/// <param name="m22">Value of the (2,2) field of the new matrix.</param>
/// <param name="m23">Value of the (2,3) field of the new matrix.</param>
/// <param name="m24">Value of the (2,4) field of the new matrix.</param>
/// <param name="m31">Value of the (3,1) field of the new matrix.</param>
/// <param name="m32">Value of the (3,2) field of the new matrix.</param>
/// <param name="m33">Value of the (3,3) field of the new matrix.</param>
/// <param name="m34">Value of the (3,4) field of the new matrix.</param>
/// <param name="offsetX">Value of the X offset field of the new matrix.</param>
/// <param name="offsetY">Value of the Y offset field of the new matrix.</param>
/// <param name="offsetZ">Value of the Z offset field of the new matrix.</param>
/// <param name="m44">Value of the (4,4) field of the new matrix.</param>
public struct Matrix3D(double m11, double m12, double m13, double m14,
    double m21, double m22, double m23, double m24,
    double m31, double m32, double m33, double m34,
    double offsetX, double offsetY, double offsetZ, double m44)
{
    /// <summary>
    /// Transform a 3D point
    /// </summary>
    /// <param name="point">Point to transform.</param>
    /// <returns>Transformed point.</returns>
    public readonly TypoPoint3D Transform(TypoPoint3D point)
    {
        MultiplyPoint(ref point);
        return point;
    }

    // Returns true if this matrix is guaranteed to be the identity matrix.
    // This is true when a new matrix has been created or after the Identity
    // has already been computed.
    //
    // NOTE: In the case of a new matrix, the _m* fields on the diagonal
    // will be uninitialized.  You should either use the properties which interpret
    // this state and return 1.0 or you can frequently early exit with a known
    // value for the identity matrix.
    //
    // NOTE: This property being false does not mean that the matrix is
    // not the identity matrix, it means that we do not know for certain if
    // it is the identity matrix.  Use the Identity property if you need to
    // know if the matrix is the identity matrix.  (The result will be cached
    // and this property will start returning true.)
    //
    private bool IsDistinguishedIdentity
    {
        readonly get
        {
            //Debug.Assert(
            //    field
            //    || (
            //        (m11 == 0.0 || m11 == 1.0) && (m12 == 0.0) && (m13 == 0.0) && (m14 == 0.0) &&
            //        (m21 == 0.0) && (m22 == 0.0 || m22 == 1.0) && (m23 == 0.0) && (m24 == 0.0) &&
            //        (m31 == 0.0) && (m32 == 0.0) && (m33 == 0.0 || m33 == 1.0) && (m34 == 0.0) &&
            //        (offsetX == 0.0) && (offsetY == 0.0) && (offsetZ == 0.0) && (m44 == 0.0 || m44 == 1.0)),
            //    "Matrix3D.IsDistinguishedIdentity - _isNotKnownToBeIdentity flag is inconsistent with matrix state.");

            return !field;
        }

        set
        {
            field = !value;

            // This not only verifies we got the inversion right, but we also hit
            // the assert above which verifies the value matches the state of the matrix.
            Debug.Assert(IsDistinguishedIdentity == value,
                "Matrix3D.IsDistinguishedIdentity - Error detected setting IsDistinguishedIdentity.");
        }
    } = true;

    //  Multiplies the given Point3D by this matrix, projecting the
    //  result back into the W=1 plane.
    //
    //  The point is modified in place for performance.
    //
    internal readonly void MultiplyPoint(ref TypoPoint3D point)
    {
        if (IsDistinguishedIdentity)
        {
            return;
        }

        var x = point.X;
        var y = point.Y;
        var z = point.Z;

        point.X = x * m11 + y * m21 + z * m31 + offsetX;
        point.Y = x * m12 + y * m22 + z * m32 + offsetY;
        point.Z = x * m13 + y * m23 + z * m33 + offsetZ;

        if (IsAffine)
        {
            return;
        }

        var w = x * m14 + y * m24 + z * m34 + m44;

        point.X /= w;
        point.Y /= w;
        point.Z /= w;
    }

    /// <summary>
    /// Determines whether the matrix is affine.
    /// </summary>
    public readonly bool IsAffine =>
        IsDistinguishedIdentity ||
        (m14 == 0.0 && m24 == 0.0 && m34 == 0.0 && Math.Abs(m44 - 1.0) < 0.0000000000000001);
}