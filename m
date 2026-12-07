Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679578;
	b=QGqLvodtJ+RfjL8lkiJyRH5lM10/1KTzEEK+isN2d7J0YtjxoDhi5xCDiNv+59w1bovx
	 NRdabq7L0P/A5nhLP+PU5fPrvZ3ZwJyG8jLRNSOWJss9JncWnNULeetNFyH4J/NZslBHm
	 WhWz9DaCcByneJwYPivISXlJqkqX5e8P+WR7TT7Z3kuIzsYEdcWSbHmLDrE/QiiPHRACg
	 v0BD/I5TWRYRpESpf9JytkS+oXDU8q1Tqa5yq4kP2rAJdWrpGPsuKWbcna37JulzLdFa+
	 lfPRs/YcjZPKb/MYsQF6rt4/WseDqt6Ma+9Wlvc43MUWCtTvm119WPn+/lrtOYmxpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679578;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+F8r8bBiUa8iK1lsd9WjCCU83pyRnOqiJTnGh/bip7I=;
	b=YpmIevQ2Q1tkoRdBP5CLoi/EfDQhuAVWouKjCSf22AHo7ikEnzDnO3lkowHVVK3TvbUo
	 2wLoLOJnMdLwFbAoxJ/5cMVlmaFMpd0qTgON55qMoBpY2w0ZYfNz2f5fC0+v2Ve9hlM2G
	 ji0IhjhbBGa57+G2Q7NdmByJD+rb76lNoQZwmvQleXQN4HB3+nQap4AYmLEN33s7ALATa
	 iwPlnfN44iidEV6i6mMxt0rWJXxrqE6U6tea4PMiYPBZWECdY1LA+AG0oQ8I0oIew8PsH
	 6dL8PEQsBBDGz75h1szk9200Tc6je9L9cdGpyh+ujVBCS9kIt1qEr7yr6jAxkJOQmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNDeqfyW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EB7606A334;
	Mon,  7 Dec 2026 21:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNDeqfyW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533EE1F0093B;
	Mon,  7 Dec 2026 21:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679577;
	bh=+F8r8bBiUa8iK1lsd9WjCCU83pyRnOqiJTnGh/bip7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZNDeqfyWAYCstbwhCY7q5wBVb5KYilpq8n+Vq4OT3dDsGNcd8MigeAap7Gdtc1jrN
	 JfNcUe28UyDpakhLCDwPE1D5fgIbGWc5vfxmZznsFwH4EA7yNkQueNB6LBrzM/4T5C
	 XL6Flb0sJfDeZEKWIKggMuQL6Urzpx8JDI5rEJjbxEYrLOvtvpyPBysjae4J8NBFgh
	 0SBoNimOP1HKW01+IUIVYA7sgAvIojdY3KP/l/6cpPYPsQTwytmw3C2gOTNPGz3kOd
	 VdAUvpsDhP/tPlY7I12K+A77GGIeZxltueGLaHG0P5hViNOKr14WcJY+BeE00KSz5h
	 Hu2vz1h88dEGA==
Message-ID: <sashiko-outbox-255188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 02/12] net: bpf_nic: Let a device reach the
 arena and nothing else
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-3-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-3-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:39:36 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] net: bpf_nic: bpf_nic_check_isolation() checks IOMMU cap not
  DMA coherency
- [Medium] net: bpf_nic: bpf_nic_map_page() allows DMA mapping of
  arena->scratch_page
- [Medium] net: bpf_nic: bpf_nic_check_isolation() allows IOMMU granule
  > PAGE_SIZE
- [Medium] net: bpf_nic: bpf_nic_dma_unmap_all() refcount > 2 memcg
  uncharge is broken
- [Medium] net: bpf_nic: bpf_nic_dma_map() skips rollback and sync on
  partial failure
- [Medium] net: bpf_nic: bpf_nic_dma_map() overwrites nic->arena without
  consistency
- [Medium] net: bpf_nic: missing cond_resched() in
  bpf_nic_dma_unmap_all() loops
- [Medium] bpf_nic: bpf_nic_check_isolation() misses relaxable IOMMU
  direct maps
- [Medium] net: bpf_nic: stale nic->arena in bpf_nic_dma_unmap_all()
  races with NAPI
- [Medium] net: bpf_nic: bpf_nic_check_isolation() misses deferred ATS
  enablement
--

commit 104a51461d653a3749fa468df5bf2ba67e47401d
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: Let a device reach the arena and nothing else

This commit adds the bpf_nic DMA mapping layer in drivers/net/bpf_nic/dma.c,
including IOMMU isolation checks, the bpf_nic_dma_map() kfunc to map BPF ar=
ena
pages into the device's IOVA space, and bpf_nic_dma_unmap_all() to tear down
those mappings on reset.

> diff --git a/drivers/net/bpf_nic/dma.c b/drivers/net/bpf_nic/dma.c
> new file mode 100644
> index 0000000000000..3458b317f4698
> --- /dev/null
> +++ b/drivers/net/bpf_nic/dma.c
> @@ -0,0 +1,170 @@

[ ... ]

> +int bpf_nic_check_isolation(struct pci_dev *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct iommu_group *group;
> +	const char *why =3D NULL;
> +
> +	group =3D iommu_group_get(dev);
> +	if (!group || !iommu_is_dma_domain(iommu_get_domain_for_dev(dev)))
> +		why =3D "no IOMMU translates its DMA";

[Severity: Medium]
Can this accept an IOMMU domain whose minimum page granule is larger than
PAGE_SIZE?

iommu_dma_init_domain() derives iovad->granule from domain->pgsize_bitmap,
which can exceed PAGE_SIZE on ARM64 (for example, 16 KiB Apple DART on a
4 KiB kernel).  Because bpf_nic_map_page() maps PAGE_SIZE chunks at PAGE_SI=
ZE
offsets, dma_iova_link() will hit WARN_ON_ONCE and return -EIO on
non-granule-aligned physical addresses, bounce through SWIOTLB without cache
syncing, or round the mapping up to iovad->granule and expose adjacent
non-arena memory to the device.

Checking that the domain's minimum page size is <=3D PAGE_SIZE here would
prevent this.

[ ... ]

> +	else if (dev->iommu->require_direct)
> +		why =3D "the platform has mapped memory for it";

[Severity: Medium]
Does checking dev->iommu->require_direct miss IOMMU_RESV_DIRECT_RELAXABLE
regions?

iommu_create_device_direct_mappings() sets dev->iommu->require_direct only
for IOMMU_RESV_DIRECT, while still creating 1:1 mappings in DMA domains for
IOMMU_RESV_DIRECT_RELAXABLE (for example, ARM64 IORT RMR entries with
ACPI_IORT_RMR_REMAP_PERMITTED).  Because bpf_nic uses the default DMA domai=
n,
those platform mappings stay active and a buggy driver can DMA to them.

dev->iommu->require_direct is also an IOMMU-core private field; walking
iommu_get_resv_regions() and rejecting both IOMMU_RESV_DIRECT and
IOMMU_RESV_DIRECT_RELAXABLE would cover both cases cleanly.

[ ... ]

> +	else if (!device_iommu_capable(dev, IOMMU_CAP_CACHE_COHERENCY))
> +		why =3D "its DMA is not coherent";

[Severity: High]
Should this check dev_is_dma_coherent(dev) instead of
IOMMU_CAP_CACHE_COHERENCY?

IOMMU_CAP_CACHE_COHERENCY reports whether the IOMMU hardware supports
coherent mappings (for example, arm_smmu_capable() checks SMMU features and
viommu_capable() always returns true), not whether the PCI endpoint itself =
is
DMA-coherent.  __dma_iova_link() sets IOMMU_CACHE strictly from
dev_is_dma_coherent(dev), so a non-coherent ARM64 device behind a coherent
IOMMU passes this check and gets non-coherent mappings while bpf_nic perfor=
ms
no per-packet DMA cache synchronization, silently corrupting descriptors and
packet data.

Passing DMA_ATTR_REQUIRE_COHERENT to dma_iova_link() in bpf_nic_map_page()
would also enforce coherency and reject SWIOTLB bouncing there.

> +	else if (pdev->ats_enabled)
> +		why =3D "ATS is on, the IOMMU would wait for a hung device";

[Severity: Medium]
Can ATS still be enabled after this check when IOMMU attachment is deferred?

In a kdump kernel with pre-enabled IOMMU translation on AMD-Vi or legacy-mo=
de
Intel VT-d, __iommu_device_set_domain() leaves dev->iommu->attach_deferred
set and pdev->ats_enabled clear through probe.  When dma_iova_try_alloc()
later triggers iommu_deferred_attach(), the IOMMU driver enables ATS via
pci_enable_ats(), leaving bpf_nic running on a device with ATS active.

Rejecting devices with deferred attach, or re-checking pdev->ats_enabled
after deferred attachment completes, would close this gap.

[ ... ]

> +static int bpf_nic_map_page(struct bpf_nic *nic, void *mem, long offset)
> +{
> +	struct page *page =3D vmalloc_to_page(mem);
> +	int err =3D -EFAULT;
> +
> +	if (!page || !get_page_unless_zero(page))
> +		return err;
> +	/* Another CPU could have freed it before we took the reference */
> +	if (vmalloc_to_page(mem) !=3D page)
> +		goto err_put;

[Severity: Medium]
Can bpf_nic_map_page() DMA-map aux->arena->scratch_page?

When a kfunc faults on an unallocated arena address,
bpf_arena_handle_page_fault() installs a present kernel PTE pointing to the
shared arena->scratch_page, which has a non-zero refcount.  Because
bpf_nic_map_page() does not reject arena->scratch_page (unlike
arena_vm_fault()), it links scratch_page into nic->iova and stores it in
nic->dma_pages.

Later, bpf_arena_alloc_pages() can map a real page at that address while DMA
and nic->dma_pages remain bound to scratch_page, letting unrelated arena
faults overwrite skb fragments lent via bpf_nic_dma_page() and causing
bpf_nic_dma_unmap_all() to uncharge the live scratch_page.

[ ... ]

> +void bpf_nic_dma_unmap_all(struct bpf_nic *nic)
> +{
> +	static DEFINE_MUTEX(uncharge_lock);	/* devices can share pages */
> +	unsigned long index, run =3D 0;
> +	struct page *page;
> +
> +	/* One IOTLB flush for each run of pages. It is never deferred. */
> +	xa_for_each(&nic->dma_pages, index, page) {
> +		run++;
> +		if (xa_load(&nic->dma_pages, index + 1))
> +			continue;
> +		dma_iova_unlink(&nic->pdev->dev, &nic->iova,
> +				PFN_PHYS(index + 1 - run), PFN_PHYS(run),
> +				DMA_BIDIRECTIONAL, 0);
> +		run =3D 0;
> +	}

[Severity: Medium]
Should both xa_for_each() loops in bpf_nic_dma_unmap_all() call
cond_resched(), matching bpf_nic_dma_map()?

An arena can map up to 4 GiB of pages, and a fragmented arena can trigger a
synchronous iommu_iotlb_sync() per run in dma_iova_unlink() on top of the
second pass under uncharge_lock.  On non-preemptible kernels this can stall
the CPU long enough to cause soft lockup warnings or RCU stalls during reset
or detach.

> +
> +	mutex_lock(&uncharge_lock);
> +	xa_for_each(&nic->dma_pages, index, page) {
> +		/*
> +		 * A socket can still hold this page. Uncharge it, so that the
> +		 * cgroup does not pay for it and for the next driver too.
> +		 */
> +		if (page_ref_count(page) > 2)
> +			memcg_kmem_uncharge_page(page, 0);
> +		put_page(page);
> +	}
> +	mutex_unlock(&uncharge_lock);

[Severity: Medium]
Is the page_ref_count(page) > 2 heuristic reliable for uncharging socket-he=
ld
pages?

If the driver freed the page via bpf_arena_free_pages() before reset (for
example in remove() or close()), arena_free_range() already dropped the
arena's reference, so a page pinned by one unread socket has refcount 2 and
stays charged to the driver's cgroup.

Conversely, a live arena page that is mmapped by userspace or shared with a
second bpf_nic device has refcount >=3D 3 with no sockets holding it, so it
gets prematurely uncharged while still in use.

Calling memcg_kmem_uncharge_page() on a live page also writes
page->memcg_data =3D 0 without synchronization, racing with lockless readers
such as folio_memcg_check().

> +	xa_destroy(&nic->dma_pages);
> +}

[Severity: Medium]
Can leaving nic->arena set here cause bpf_nic_dma_page() to return the wrong
page after live driver updates?

If a driver update replaces arena A with an intermediate driver that does n=
ot
map DMA before A is freed, vmalloc can place a subsequent driver's arena C
overlapping A at a shifted offset (C =3D A + delta).  When that driver calls
bpf_nic_dma_map() for the first time from configure() or service() while NA=
PI
is already running:

CPU0                                CPU1
                                    bpf_nic_dma_page(nic, C + off1)
                                      READ_ONCE(nic->arena) /* stale A */
bpf_nic_dma_map(...)
  WRITE_ONCE(nic->arena, C)
  xa_store(&nic->dma_pages,
           PFN_DOWN(off1 + delta),
           page_2, ...)
                                      xa_load(&nic->dma_pages,
                                              PFN_DOWN(C + off1 - A))
                                        <-- returns page_2, not page_1

CPU1 then lends an unrelated arena page into an skb or checks the wrong
page's refcount in bpf_nic_rx_busy().  Clearing nic->arena to NULL here whi=
le
NAPI is stopped prevents a stale base from ever matching a valid index.

[ ... ]

> +	WRITE_ONCE(nic->arena, mem__arena - offset);

[Severity: Medium]
Should bpf_nic_dma_map() reject a call whose arena base differs from an
already-set nic->arena?

Nothing enforces that all struct_ops programs in a bpf_nic_ops map share a
single BPF arena.  If one sleepable op maps pages from one arena and a later
op calls bpf_nic_dma_map() on a second arena, overwriting nic->arena breaks
subsequent bpf_nic_dma_page() offset calculations for the already-mapped
pages in nic->dma_pages.

> +	for (done =3D 0; done < size; done +=3D PAGE_SIZE) {
> +		err =3D bpf_nic_map_page(nic, mem__arena + done, offset + done);
> +		if (err)
> +			return err;
> +		cond_resched();
> +	}
> +	return dma_iova_sync(&nic->pdev->dev, &nic->iova, offset, size);
> +}

[Severity: Medium]
Does bpf_nic_dma_map() leak partial mappings and skip dma_iova_sync() when
bpf_nic_map_page() fails mid-loop or dma_iova_sync() returns an error?

Returning early leaves pages in [0, done) pinned, linked in nic->iova, and
published in nic->dma_pages, so retries over an overlapping range fail with
-EBUSY until the next reset and the IOTLB is never synced as dma_iova_link()
requires.

On the success path, bpf_nic_map_page() also publishes each page in
nic->dma_pages before dma_iova_sync() completes, exposing pages to concurre=
nt
NAPI callers of bpf_nic_dma_page() before the IOMMU page tables are synced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D2
