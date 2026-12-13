# GPU VRAM texture budget estimator for indie game developers.
# Companion library to [GameDevDB](https://gamedevdb.com).
module GddbVram
  VERSION = "0.1.0"

  # Texture compression formats with bytes per pixel.
  enum Format
    RGBA8
    RGBA16F
    BC7
    BC3
    BC1
    ASTC4x4
    ASTC6x6
    ASTC8x8

    def bytes_per_pixel : Float64
      case self
      when RGBA8   then 4.0
      when RGBA16F then 8.0
      when BC7     then 1.0
      when BC3     then 1.0
      when BC1     then 0.5
      when ASTC4x4 then 1.0
      when ASTC6x6 then 16.0 / 36.0
      when ASTC8x8 then 0.25
      else              4.0
      end
    end
  end

  # Estimates VRAM bytes for a texture, optionally with a full mipmap chain (~1.333x).
  def self.estimate_bytes(width : Int32, height : Int32, format : Format = Format::BC7, mipmaps : Bool = true) : Int64
    base = width.to_f64 * height.to_f64 * format.bytes_per_pixel
    (mipmaps ? base * (4.0 / 3.0) : base).ceil.to_i64
  end

  # Estimates VRAM footprint in MiB.
  def self.estimate_mib(width : Int32, height : Int32, format : Format = Format::BC7, mipmaps : Bool = true) : Float64
    (estimate_bytes(width, height, format, mipmaps).to_f64 / (1024.0 * 1024.0)).round(2)
  end
end
