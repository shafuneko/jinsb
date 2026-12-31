#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

BOOL KRWIsCanonicalKernelAddress(uint64_t address);
// Canonicalize a kernel address for the carrier. On 42-bit kernels that do not use MTE pointer tags
// (kernelUsesMTE == NO: M1/M2 iPads, where bits 59:56 of heap pointers are PAC signatures) bits above
// bit 41 are dropped and bit 41 is sign-extended, removing the PAC bits the socket/ANE carriers cannot use.
// MTE kernels (42-bit iPhone A19/A20) keep the original tagged address; the 0xfffffd physical-aperture alias
// and 39-bit/other kernels are unchanged.
uint64_t KRWCanonicalizeKernelAddress(uint64_t address, uint32_t vaBits, BOOL kernelUsesMTE);
NSString *KRWHex64(uint64_t value);

uint32_t KRWRead32(NSData *data, NSUInteger offset);
uint64_t KRWRead64(NSData *data, NSUInteger offset);
BOOL KRWWrite32(NSMutableData *data, NSUInteger offset, uint32_t value);
BOOL KRWWrite64(NSMutableData *data, NSUInteger offset, uint64_t value);

NS_ASSUME_NONNULL_END
