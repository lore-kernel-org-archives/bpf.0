Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686307;
	b=W3o0az7KDX4ytQa9vMqyP+opia16h+I17Xd/Tkrn41HEE9Je90/5UtZwQrEVWZqQFNlI
	 7J5vyo0wJiX0L1suBt3sUSeQoHxDY/pRvg+6j9KzMD84duL8leKopk8FWM5LjmHPVaKPN
	 3nvyQaixajLdyvHBBi50IZrSrNifrR0rvO3Ea9h7bIdw2L2sk1XAN+wZhYFVs0KExBFQ+
	 hR+3sEKJHjqRkmEWRpHroU4LRAUOCQizeNvu9zgs4fuhY1ZhReQB3ABa7NQkBfMeIWK2I
	 p6C46AN36K8qYZwWII+GZMzJ/yOZnX7Qdh/hcREXWDARm7nYeLEw6OphHHLmGHnxcRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bApFrZRvzd8CoDjsvWl8GMFxqHfocHsB7Y9k41fM6ns=;
	b=ilQZFdRKidkdxEJUDU79+wQtQaqJNFJaEYDntfET9QXuwJoGi67tnGSNKxsWKO6y+BOC
	 iFAX1+/s74TdiABPrPG5P9c/ARNpKwCvTYxKMqXuMClkecN8Kacl5B4R9Y3HyZdnDDtIk
	 rf44fJhghEu7slXQ/xAsAPM4U6Tyx+Yon/ONDgNcqy+INIGADDvdU4VVnaL5SmhxLGcyE
	 lqMk4TqpJbS9hjVNj57sZ4myDVQAoycN7PMYwG/GmzZ/j41ai9vwM0Zypk55KE87Hihq+
	 4GjrhqoZ2lLsVQ9xB1vWy/gUbTXdqH/aclL7ROhAq2DvBMPTPLgtzhLirCjeYTa9H+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azF7WOeC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E453606A31D;
	Mon,  7 Dec 2026 23:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azF7WOeC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3AF81F0093B;
	Mon,  7 Dec 2026 23:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686307;
	bh=bApFrZRvzd8CoDjsvWl8GMFxqHfocHsB7Y9k41fM6ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=azF7WOeC+kQQUlGtIUYpdmvhrDR+U5XbLSkFchQrPTD91ElNycXGREztOa+l1EMgM
	 3oCuUVpoxJL/6QfxaraIGpjE4Ruonx+5okR43STDzViV0Z8AHxMd/ewrh3hmQsdn7s
	 IZQuMoSFEilOLN34y2bGBLEY+LvPGvRuGIqsR779ZGbPdq/bxc6Jb2PiyihRimOSBF
	 DNFgfGVTOI+yMTxLHGfc50qreHRxl60RxvDNZQuvDmi95wboGYbh7VVwBqdpUHL+y8
	 DClm2EXi6WV2R97k4jdjF+DIADFSrck3VvX4u+CcyJFSQ842U9/v41/eZ9GAL/Z+EH
	 Mol16A4LLwgXg==
Message-ID: <sashiko-outbox-255388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 06/12] net: bpf_nic: Add the loader and what
 drivers share
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-7-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-7-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:31:46 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] net: bpf_nic: rx_bufs_alloc() sub-page packing demotes RX
  lending to copies
- [Medium] net: bpf_nic: heap_init() frees full arena range on every
  probe()
- [Medium] net: bpf_nic: missing __BPF_FEATURE_LOAD_ACQ_STORE_REL guard
  in driver.h
- [Low] net: bpf_nic: rx_buf_pass() checks busy and swaps on
  BPF_NIC_RX_ERROR
- [Low] net: bpf_nic: attach_driver() unbinds bpf_nic on BPF_OBJ_PIN
  failure
- [Low] net: bpf_nic: unchecked getcwd()/strchr() and argv[1] path in
  load.c main()
- [Low] net: bpf_nic: bpftool bootstrap sub-make leaks CROSS_COMPILE and
  CC
--

commit 097c018a6ffb8c0313a0c3b07def26b7e621da92
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: Add the loader and what drivers share

This commit adds the shared BPF NIC driver header (driver.h), the
userspace loader (load.c), and the Makefile used to build BPF NIC drivers.

> diff --git a/drivers/net/bpf_nic/progs/Makefile b/drivers/net/bpf_nic/pro=
gs/Makefile
> new file mode 100644
> index 0000000000000..56a021fb88f7d
> --- /dev/null
> +++ b/drivers/net/bpf_nic/progs/Makefile
> @@ -0,0 +1,42 @@

[ ... ]

> +# bpftool runs on the host. Keep the flags of the target away from it.
> +MAKEOVERRIDES :=3D
> +$(tools)/bpftool:
> +	mkdir -p $(@D)
> +	CFLAGS=3D LDFLAGS=3D $(MAKE) -C $(srctree)/tools/bpf/bpftool \
> +		OUTPUT=3D$(out)/bpftool/ SKIP_CRYPTO=3D1 bootstrap

[Severity: Low]
Can CROSS_COMPILE, CC, and EXTRA_LDFLAGS still leak into the host bpftool
bootstrap build here?

Clearing MAKEOVERRIDES removes command-line assignments from MAKEFLAGS,
but GNU Make still exports them into the recipe environment.  Inside
tools/bpf/bpftool/Makefile, the libelf-zstd feature check runs with CC
rather than HOSTCC and controls whether -lzstd is added to LIBS_BOOTSTRAP
(and EXTRA_LDFLAGS is appended to HOST_LDFLAGS), so cross-compiling fails
to link host bpftool when host and target disagree on libelf-zstd.
Clearing CROSS_COMPILE=3D, CC=3D, and EXTRA_LDFLAGS=3D on the sub-make
invocation would keep target flags out.

> diff --git a/drivers/net/bpf_nic/progs/driver.h b/drivers/net/bpf_nic/pro=
gs/driver.h
> new file mode 100644
> index 0000000000000..bebb7b7770ce0
> --- /dev/null
> +++ b/drivers/net/bpf_nic/progs/driver.h
> @@ -0,0 +1,238 @@

[ ... ]

> +#define smp_load_acquire(p)	__atomic_load_n(p, __ATOMIC_ACQUIRE)
> +#define smp_store_release(p, v)	__atomic_store_n(p, v, __ATOMIC_RELEASE)

[Severity: Medium]
Should these check __BPF_FEATURE_LOAD_ACQ_STORE_REL to avoid silent
miscompilation on Clang 18-20?

Clang versions before 21 support -mcpu=3Dv4 and accept these builtins with
no error or warning, but lower them to plain LDX/STX instructions without
barriers.  Because the Makefile defaults to CLANG ?=3D clang with no version
check, drivers build cleanly and pass the verifier while dropping
acquire/release ordering on arm64, which can cause cross-CPU publication
races between xmit() and poll() (spurious arena faults or premature TX
completions).  A compile-time #error when __BPF_FEATURE_LOAD_ACQ_STORE_REL
is not defined, or a barrier fallback like in
tools/testing/selftests/bpf/libarena/include/bpf_atomic.h, would catch
this at build time.

[ ... ]

> +/* For probe(). Frees all pages that the driver had before the reset. */
> +static inline void heap_init(const struct bpf_nic_hw *hw)
> +{
> +	bpf_arena_free_pages(&arena, (void __arena *)HEAP_START,
> +			     (HEAP_END - HEAP_START) / PAGE_SIZE);
> +	heap.next =3D HEAP_START;
> +	heap.dma_base =3D hw->dma_base;
> +	heap.node =3D hw->node;
> +}

[Severity: Medium]
Does heap_init() need to call bpf_arena_free_pages() on the initial
probe() when heap.next is still zero?

arena_map_alloc() pre-populates the intermediate page tables for the whole
arena, so arena_free_range() holds arena->spinlock with IRQs disabled
while running ptep_get_and_clear() over every PTE in [HEAP_START,
HEAP_END) (61,440 PTEs for the default 240 MB range) and then broadcasts
flush_tlb_kernel_range() to all CPUs even when zero pages were mapped.
Skipping bpf_arena_free_pages() when !heap.next would avoid this IRQ-off
latency and TLB shootdown on initial driver attach.

[ ... ]

> +static inline int rx_bufs_alloc(struct bpf_nic *nic, struct rx_buf __are=
na *buf,
> +				u32 count, u32 size)
> +{
> +	u8 __arena *mem =3D dma_alloc(nic, 2 * count * size);
> +
> +	if (!mem)
> +		return -ENOMEM;
> +
> +	for (u32 i =3D 0; i < count; i++) {
> +		buf[i].mem =3D mem + i * size;
> +		buf[i].spare =3D mem + (count + i) * size;
> +		buf[i].size =3D size;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Does packing rx_buf mem and spare regions without PAGE_SIZE alignment
demote RX lending to full-frame copies whenever size is not a page
multiple?

bpf_nic_rx_busy() checks whole-page refcounts from
PTR_ALIGN_DOWN(buf__arena, PAGE_SIZE), and bpf_nic_rx() calls get_page()
immediately during ops->poll() while bpf_nic_receive() is deferred until
ops->poll() returns.  When multiple descriptors share a page (for example,
10 KB buffers on 4 KB or 64 KB pages), a single small frame
(<=3D RX_COPYBREAK) leaves one descriptor unswapped while its page-sharing
neighbors swap mem and spare in rx_buf_post().  On the next poll, lending
from the out-of-phase descriptor raises the shared page's refcount to 3,
causing bpf_nic_rx_busy() to report busy for every neighbor whose spare
lies on that page and forcing copies even with no slow readers.

[ ... ]

> +/* For poll(). Passes the frame at @offset to the stack, lent or copied.=
 */
> +static __always_inline void rx_buf_pass(struct rx_buf __arena *buf,
> +					struct bpf_nic_poll *poll, u32 offset,
> +					u32 len, u32 hash, u32 flags)
> +{
> +	if (len > RX_COPYBREAK && !buf->asked) {
> +		buf->asked =3D true;
> +		buf->lent =3D !bpf_nic_rx_busy(poll, buf->spare, buf->size);
> +	}
> +	if (len > RX_COPYBREAK && buf->lent)
> +		flags |=3D BPF_NIC_RX_LEND;
> +	bpf_nic_rx(poll, buf->mem + offset, len, hash, flags);
> +}

[Severity: Low]
Should rx_buf_pass() skip the bpf_nic_rx_busy() check when
BPF_NIC_RX_ERROR is set in flags?

bpf_nic_rx() drops errored frames immediately without lending, so calling
bpf_nic_rx_busy() for errored frames larger than RX_COPYBREAK wastes
XArray page lookups, consumes the per-poll q->rx_pages budget, and causes
rx_buf_post() to swap mem and spare needlessly.

> diff --git a/drivers/net/bpf_nic/progs/load.c b/drivers/net/bpf_nic/progs=
/load.c
> new file mode 100644
> index 0000000000000..5526919002872
> --- /dev/null
> +++ b/drivers/net/bpf_nic/progs/load.c
> @@ -0,0 +1,181 @@

[ ... ]

> +static void attach_driver(struct drv *skel)
> +{
> +	int link =3D drv__driver__attach(skel);
> +
> +	if (link < 0 && errno =3D=3D EBUSY)
> +		return update_driver(skel);
> +	if (link < 0 && errno !=3D ENODEV)
> +		err(1, "attach to %s, left as it was (see dmesg)", dev);
> +	if (link < 0) {
> +		take_card();
> +		link =3D drv__driver__attach(skel);
> +	}
> +	if (link < 0) {
> +		warn("attach to %s (see dmesg)", dev);
> +	} else {
> +		unlink(pin);	/* left by a link whose device was unbound */
> +		if (!pin_cmd(BPF_OBJ_PIN, link))
> +			return;
> +		warn("pin %s (needs bpffs)", pin);
> +	}
> +	give_card_back();
> +	exit(1);
> +}

[Severity: Low]
Should give_card_back() only be called here if take_card() actually took
the card?

When the device is already bound to bpf_nic without a BPF driver, the
first drv__driver__attach() succeeds without calling take_card().  If
pin_cmd(BPF_OBJ_PIN, link) then fails (for example, bpffs is not mounted),
falling through to give_card_back() unbinds bpf_nic and rebinds a C
driver, violating the documented contract that a card already bound to
bpf_nic stays with it until "off".  Only calling give_card_back() when
take_card() ran would let process exit close the link fd while keeping the
device on bpf_nic.

[ ... ]

> +int main(int argc, char **argv)
> +{
> +	bool off =3D argc =3D=3D 3 && !strcmp(argv[2], "off");
> +	struct drv *skel =3D drv__open();
> +
> +	if (argc !=3D 2 && !off)
> +		errx(2, "usage: %s 0000:01:00.0 [off]", argv[0]);
> +	if (!skel || chdir("/sys/bus/pci/devices") || chdir(argv[1]))
> +		err(1, "%s", argv[1]);
> +	dev =3D basename(getcwd(NULL, 0));
> +	if (!is_supported(skel))
> +		errx(1, "%s is not a card of this driver", dev);
> +
> +	/* bpffs takes no dots */
> +	snprintf(pin, sizeof(pin), "/sys/fs/bpf/nic-%s", dev);
> +	*strchr(pin, '.') =3D '_';

[Severity: Low]
Can *strchr(pin, '.') =3D '_' dereference NULL here?

If argv[1] resolves to a directory whose basename contains no dot (with
matching vendor/device files), strchr() returns NULL and crashes with
SIGSEGV; if dev contains multiple dots, only the first is replaced.

Two related issues in the same block: getcwd(NULL, 0) is passed unchecked
to basename(), which returns "." on failure (for example on ENOMEM or
concurrent PCI hot-unplug) and silently uses "." as the device name.
Also, chdir(argv[1]) does not reject '/' or '..', so a path outside
/sys/bus/pci/devices lets rebind() follow symlinks on relative O_WRONLY
writes and unlink a pinned BPF link under /sys/fs/bpf/.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D6
