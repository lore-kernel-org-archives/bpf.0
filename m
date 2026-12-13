Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202285;
	b=NdKb+WpwdlgdR/0PbIQ4KHrwdgWLO4tfAbFyFSKtGv888CS65QRzijlItyAddOhCdfAJ
	 WNz2V0CIBwuH1N6b1Q7B4w160oZB8N0wJi6CI416Q8uCBNHzy4OzQvzH7PmIiHOiM0gLz
	 e6YNoFsfsf1VykPS3pktNBoQbyHQnOOLYkWjpCN73FS7Logs+Gddj+9PcBZtKaVPXMWq4
	 qCFKgUaGiN1EJg0kWTKevg6XwJJeLWsUjpjylChj2Je13svcEBkAgqAaRNJMpCw/i45iP
	 jxkNSIDVD1uAKbALsFOoBlXDiT2CutWanOLQcdCI1mw1PRftzoV6Gh7DLX9l7s48pdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WRvrK70aAYCiGmzAH9zUN1B1qmdpqado+6YzyHkHMr8=;
	b=H9qzT/QOdKlkCFiZPNNQMfaMis7U1d1L+X34AFMNt1iPh20/+zHM13MgHQq0aoPJUFDR
	 YPB8yUijEhr35Brdct/23uCOFyjtQr+WKG7KFkyNIHTlEGOsoPVHC3uCEPCwxGoG276EM
	 XweLWwejeCrRM9y6m/c/+1Fp2dIcuf2Ve5Lb3i2+o67+8KNVE99dF3hrIkhfuvvshKheN
	 DFr3y7YKSgYgZirczjTwUG9K2pDnO7J8r1C+Is3E/jBRJfbR7GOUAXljO3iUeir+OA0/H
	 r2hQlJRJek/syfL6IXUvbrGcmcvPcWpM0xRsZYLf7gjGNxSetv+zYUx0+G9Yk7eU80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzUkd0jv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4111A606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzUkd0jv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0D41F00936;
	Sun, 13 Dec 2026 22:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202284;
	bh=WRvrK70aAYCiGmzAH9zUN1B1qmdpqado+6YzyHkHMr8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AzUkd0jvldM4ioNFyO/7y8WLk8AkaJECyj+fdjl4AY14JntOpnDynVYAAGDpDNIZ1
	 5dLLAvQxgaKbEoRMPEBfbHZRZTrB6/X2mBNAKRv4WisQhKs2WW2f1q3ebwgU7hSKKv
	 9/XwyXvIYBxExtm7vyapHFyTu9o0PONRxjRCsvDdS3dZRSu8IeZF8jvBwWARXqKgY4
	 SgxitVabDw4ViWM89ufpqZFwq22Nu3e34opJHq9lE5bMesQ1ClJbU58ptxGeiXhV1D
	 rTQD2r8BrhN/5VUlnbFQoTrvpK1UDBleV6O1jZAlX3K35WVbTQCY4ar8fddc+B1ItW
	 N2erEQFxxmzQw==
Message-ID: <sashiko-outbox-267383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 05/22] resolve_btfids: Keep the tags of entry
 points
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-6-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-6-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:51:23 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] bpf: read_relocs() parses .rela.dyn without filtering type or
  symtab
- [Medium] bpf: decode() calls image_reloc() on non-relocatable images
- [Medium] bpf: scan_func_ptrs() marks NOKPROBE_SYMBOL and init/exit
  data as tables
- [Low] bpf: scan_func_ptrs() runs redundant per-word searches
  single-threaded
- [Low] tools/bpf/resolve_btfids: missing SHN_LORESERVE check in
  image_data_symbol()
- [Low] tools/bpf/resolve_btfids: excess module reloc loading and linear
  realloc()
--

commit 841303aa232a33930e0e1a8b407250c4749c374d
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Keep the tags of entry points

This commit scans initialized data symbols for function pointers to mark
functions referenced in tables, and stops transitive error-return pruning in
prune_callee() at those functions.  It also extends image_open() to load
SHF_ALLOC data sections and .rela.dyn relocations so pointer values can be
read on both vmlinux and modules.

[ ... ]

> diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_=
btfids/fmodret_scan.c
> index 73225c46c9021..484f63b0db50f 100644
> --- a/tools/bpf/resolve_btfids/fmodret_scan.c
> +++ b/tools/bpf/resolve_btfids/fmodret_scan.c
> @@ -273,6 +273,24 @@ static void *scan_thread(void *arg)
>  	return NULL;
>  }
> =20
> +/* A table is a variable which is initialized with pointers to functions=
 */
> +static void scan_func_ptrs(struct scan *s)
> +{
> +	uint64_t addr, size, off, ptr;
> +	struct func *f;
> +	size_t i;
> +
> +	for (i =3D 1; i < s->img->nr_symbols; i++) {
> +		size =3D image_data_symbol(s->img, i, &addr);
> +		for (off =3D 0; off + sizeof(ptr) <=3D size; off +=3D sizeof(ptr)) {
> +			ptr =3D image_read_ptr(s->img, addr + off);
> +			f =3D ptr ? scan_func_at(s, ptr) : NULL;
> +			if (f)
> +				f->fptr_mask |=3D FPTR_BIT(off);
> +		}
> +	}
> +}
> +
>  int scan_run(struct scan *s)
>  {
>  	pthread_t threads[MAX_THREADS];
> @@ -282,6 +300,7 @@ int scan_run(struct scan *s)
>  	cpu_set_t cpus;
>  	struct func *f;
> =20
> +	scan_func_ptrs(s);
>  	/* The build waits for vmlinux, while make does the modules in parallel=
 */

[Severity: Low]
Can scan_func_ptrs() avoid redundant per-word lookups and single-threaded
scanning?

This runs serially before the worker threads start and visits every 8-byte
word of every STT_OBJECT symbol on vmlinux and modules.  On each word,
image_read_ptr() binary-searches img->relocs and linearly scans
img->sections in image_bytes() (even when a relocation matched), and
scan_func_at() binary-searches s->funcs for every non-zero word including
strings and integers.  On relocatable modules, image_read_ptr() ignores
section bytes, so stepping every 8 bytes through large zero-reloc data
arrays is unnecessary.

Resolving the section slice once per symbol, advancing a relocation cursor
over [addr, addr + size) (or iterating only relocations on modules), and
range-checking ptr against s->funcs before calling bsearch() would remove
most of this build-time overhead.

[ ... ]

> diff --git a/tools/bpf/resolve_btfids/image.c b/tools/bpf/resolve_btfids/=
image.c
> index a0752714be5fa..8e0b7e7211bf2 100644
> --- a/tools/bpf/resolve_btfids/image.c
> +++ b/tools/bpf/resolve_btfids/image.c

[ ... ]

> @@ -86,6 +87,30 @@ const struct image_reloc *image_reloc(const struct ima=
ge *img, uint64_t addr, si
>  	return lo < img->nr_relocs && img->relocs[lo].addr - addr < len ? &img-=
>relocs[lo] : NULL;
>  }
> =20
> +uint64_t image_data_symbol(const struct image *img, size_t idx, uint64_t=
 *addr)
> +{
> +	GElf_Sym sym;
> +
> +	if (!gelf_getsym(img->symbols, idx, &sym) || GELF_ST_TYPE(sym.st_info) =
!=3D STT_OBJECT ||
> +	    sym.st_shndx >=3D img->nr_sections || !img->sections[sym.st_shndx].=
size)
> +		return 0;
> +	*addr =3D symbol_address(img, idx, &sym);
> +	return sym.st_size;
> +}

[Severity: Medium]
Should image_data_symbol() exclude non-table metadata and init/exit
sections?

NOKPROBE_SYMBOL() emits a static unsigned long STT_OBJECT in
_kprobe_blacklist (merged into .init.data in vmlinux), and .init.data,
.init.rodata, and .exit.data are all recorded as SHF_ALLOC SHT_PROGBITS
sections.  While scan_thread() skips .init.text, scan_func_ptrs() scans
these symbols and sets f->fptr_mask on the referenced functions, stopping
prune_callee() from transitively pruning kprobe-blacklisted functions and
init/exit references as if they were dispatch-table entry points.

[Severity: Low]
Is a sym.st_shndx >=3D SHN_LORESERVE check missing here?

In an ELF object with more than SHN_LORESERVE (65280) sections, an
STT_OBJECT symbol with a reserved section index (such as SHN_ABS,
SHN_COMMON, or SHN_XINDEX) passes sym.st_shndx >=3D img->nr_sections and
indexes an unrelated section in img->sections[].  If that section has a
non-zero size, symbol_address() returns 0 while image_data_symbol() returns
sym.st_size, causing scan_func_ptrs() to scan sym.st_size bytes starting at
address 0.

[ ... ]

> @@ -114,7 +139,7 @@ static int read_relocs(struct image *img, Elf_Scn *sc=
n, const GElf_Shdr *shdr)
>  		    !gelf_getsym(img->symbols, GELF_R_SYM(rela.r_info), &sym))
>  			return -EINVAL;
>  		s =3D symbol_address(img, GELF_R_SYM(rela.r_info), &sym);
> -		if (!s)
> +		if (!s && img->relocatable)
>  			continue;
>  		relocs[img->nr_relocs].addr =3D image_address(img, shdr->sh_info, rela=
.r_offset);
>  		relocs[img->nr_relocs++].target =3D s + rela.r_addend;

[Severity: Medium]
Can read_relocs() parse .rela.dyn safely without checking the relocation
type and symbol table?

On arm64 vmlinux builds with CONFIG_RELOCATABLE=3Dy, vmlinux.lds.S discards
.dynsym, so any non-R_AARCH64_RELATIVE entry in .rela.dyn with a non-zero
symbol index (such as R_AARCH64_ABS64 for an undefined weak symbol) is
looked up in .symtab via img->symbols.  That either resolves an unrelated
symbol or fails gelf_getsym() with -EINVAL and aborts the build.

Relaxing the skip condition to !s && img->relocatable also keeps
R_AARCH64_NONE entries (sym 0, addend 0), which can match in
image_read_ptr() and mask valid in-place pointers with 0.  On relocatable
modules, non-64-bit relocations at 8-byte aligned offsets in STT_OBJECT
symbols are also treated as 64-bit function pointers.

For !img->relocatable, filtering for relative dynamic relocations (such as
R_AARCH64_RELATIVE with symbol index 0) and using rela.r_addend directly
would match arch/arm64/kernel/pi/relocate.c, and modules can filter for
pointer-sized absolute relocations when resolving data pointers.

> @@ -186,7 +211,7 @@ int image_open(struct image *img, Elf *elf)
>  			img->nr_symbols =3D shdr.sh_size / shdr.sh_entsize;
>  			img->strndx =3D shdr.sh_link;
>  		}
> -		if (!(shdr.sh_flags & SHF_EXECINSTR) || shdr.sh_type !=3D SHT_PROGBITS)
> +		if (!(shdr.sh_flags & SHF_ALLOC) || shdr.sh_type !=3D SHT_PROGBITS)
>  			continue;
>  		data =3D elf_getdata(scn, NULL);
>  		if (!data || data->d_size !=3D shdr.sh_size)

[Severity: Low]
Does loading relocations for every SHF_ALLOC SHT_PROGBITS section cause
avoidable build-time overhead on modules?

Broadening this check causes the SHT_RELA loop on relocatable modules to
load relocations for large metadata sections that contain no STT_OBJECT
tables (such as __mcount_loc, .orc_unwind_ip, __jump_table, and
__bug_table).  Because read_relocs() grows img->relocs with an exact-size
realloc(img->relocs, (img->nr_relocs + nr) * sizeof(*relocs)) per section,
this causes quadratic reallocation copying and inflates the subsequent
qsort() and image_reloc() searches.

> @@ -201,11 +226,15 @@ int image_open(struct image *img, Elf *elf)
>  	if (err)
>  		return err;
> =20
> -	for (i =3D 1; img->relocatable && i < img->nr_sections; i++) {
> +	for (i =3D 1; i < img->nr_sections; i++) {
>  		scn =3D elf_getscn(elf, i);
>  		if (!gelf_getshdr(scn, &shdr))
>  			return -EINVAL;
> -		if (shdr.sh_type !=3D SHT_RELA || !img->sections[shdr.sh_info].size)
> +		if (shdr.sh_type !=3D SHT_RELA || !shdr.sh_size)
> +			continue;
> +		/* The vmlinux of arm64 may have its pointers only in .rela.dyn */
> +		if (!(shdr.sh_flags & SHF_ALLOC) &&
> +		    !(img->relocatable && img->sections[shdr.sh_info].size))
>  			continue;
>  		err =3D read_relocs(img, scn, &shdr);
>  		if (err)

[Severity: Medium]
Now that img->relocs is populated from .rela.dyn on arm64 vmlinux, does
decode() still need an s->img->relocatable guard?

tools/bpf/resolve_btfids/fmodret_scan.c:decode() {
	...
		if (insn->kind < TEXT_BRANCH || !insn->imm)
			continue;
		/* The field is relative to its own address, and 0 in a relocatable file =
*/
		reloc =3D image_reloc(s->img, insn->addr, insn->len);
		if (reloc)
			insn->imm +=3D reloc->target - reloc->addr;
	...
}

arch/arm64/Makefile links relocatable vmlinux with -z notext, which allows
.rela.dyn entries inside executable sections; if one overlaps a decoded
branch or call with non-zero insn->imm, decode() corrupts its already-final
target immediate, violating the image.h contract.  Even without an overlap,
every branch and call decoded across arm64 vmlinux now runs a binary search
over the full .rela.dyn array instead of returning in O(1).  Guarding the
lookup in decode() with s->img->relocatable would prevent both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D5
