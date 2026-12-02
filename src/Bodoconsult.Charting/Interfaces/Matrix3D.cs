// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Diagnostics;

namespace Bodoconsult.Charting.Interfaces;

/// <summary>
/// 3D matrix
/// </summary>
public struct Matrix3D
{
    private readonly double _m11;
    private readonly double _m12;
    private readonly double _m13;
    private readonly double _m14;

    private readonly double _m21;
    private readonly double _m22;
    private readonly double _m23;
    private readonly double _m24;

    private readonly double _m31;
    private readonly double _m32;
    private readonly double _m33;
    private readonly double _m34;

    private readonly double _offsetX;
    private readonly double _offsetY;
    private readonly double _offsetZ;

    private readonly double _m44;

    // Internal matrix representation
    private bool _isNotKnownToBeIdentity;

    /// <summary>
    /// Constructor that sets matrix's initial values.
    /// </summary>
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
    public Matrix3D(double m11, double m12, double m13, double m14,
        double m21, double m22, double m23, double m24,
        double m31, double m32, double m33, double m34,
        double offsetX, double offsetY, double offsetZ, double m44)
    {
        _m11 = m11;
        _m12 = m12;
        _m13 = m13;
        _m14 = m14;
        _m21 = m21;
        _m22 = m22;
        _m23 = m23;
        _m24 = m24;
        _m31 = m31;
        _m32 = m32;
        _m33 = m33;
        _m34 = m34;
        _offsetX = offsetX;
        _offsetY = offsetY;
        _offsetZ = offsetZ;
        _m44 = m44;

        // This is not known to be an identity matrix so we need
        // to change our flag from it's default value.  We use the field
        // in the ctor rather than the property because of CS0188.
        _isNotKnownToBeIdentity = true;
    }

    /// <summary>
    /// Transform a 3D point
    /// </summary>
    /// <param name="point">Point to transform.</param>
    /// <returns>Transformed point.</returns>
    public Point3D Transform(Point3D point)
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
        get
        {
            Debug.Assert(
                _isNotKnownToBeIdentity
                || (
                    (_m11 == 0.0 || _m11 == 1.0) && (_m12 == 0.0) && (_m13 == 0.0) && (_m14 == 0.0) &&
                    (_m21 == 0.0) && (_m22 == 0.0 || _m22 == 1.0) && (_m23 == 0.0) && (_m24 == 0.0) &&
                    (_m31 == 0.0) && (_m32 == 0.0) && (_m33 == 0.0 || _m33 == 1.0) && (_m34 == 0.0) &&
                    (_offsetX == 0.0) && (_offsetY == 0.0) && (_offsetZ == 0.0) && (_m44 == 0.0 || _m44 == 1.0)),
                "Matrix3D.IsDistinguishedIdentity - _isNotKnownToBeIdentity flag is inconsistent with matrix state.");

            return !_isNotKnownToBeIdentity;
        }

        set
        {
            _isNotKnownToBeIdentity = !value;

            // This not only verifies we got the inversion right, but we also hit the
            // the assert above which verifies the value matches the state of the matrix.
            Debug.Assert(IsDistinguishedIdentity == value,
                "Matrix3D.IsDistinguishedIdentity - Error detected setting IsDistinguishedIdentity.");
        }
    }

    //  Multiplies the given Point3D by this matrix, projecting the
    //  result back into the W=1 plane.
    //
    //  The point is modified in place for performance.
    //
    internal void MultiplyPoint(ref Point3D point)
    {
        if (IsDistinguishedIdentity)
        {
            return;
        }

        var x = point.X;
        var y = point.Y;
        var z = point.Z;

        point.X = x * _m11 + y * _m21 + z * _m31 + _offsetX;
        point.Y = x * _m12 + y * _m22 + z * _m32 + _offsetY;
        point.Z = x * _m13 + y * _m23 + z * _m33 + _offsetZ;

        if (IsAffine)
        {
            return;
        }

        var w = x * _m14 + y * _m24 + z * _m34 + _m44;

        point.X /= w;
        point.Y /= w;
        point.Z /= w;
    }

    /// <summary>
    /// Determines whether the matrix is affine.
    /// </summary>
    public bool IsAffine =>
        IsDistinguishedIdentity ||
        (_m14 == 0.0 && _m24 == 0.0 && _m34 == 0.0 && _m44 == 1.0);
}