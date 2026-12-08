Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691625;
	b=NF2ImR8TddZqYStzHk8Jrc2+JFWq/GcZHXK7oKb+M2cMQ8CrDWupszAacx4luzquXva5
	 J1wtn3bnlYuotnrWmQ24tmd54XLXIiZaU8BwkvDL4prAjW3uRaGmpIj3lLB7EuMmatRvh
	 KpO2drUNi95ettoIL+gURZwUQsF91OPQf3iFogZ6GxuZhvSsOC3UbF4hMHfAS4vStlUds
	 xXKVLY5zZmnNEuQIGUYOYgKXoF2ZD5j1QO3h2xH6enDVeFzcOq+uQdaQ05bxqsXUJK5ND
	 lbLwAdblzvkiXvwz6+6x9eDFC/gSBD1gTSAUUK7e3CWSnJu12SsTAx2nKDEnJQ4GjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sSPhz5uuBa8bom3bVjgK13DDSH1kjqMSMNRrFjAza14=;
	b=0Tp6nFntYwOdHO4v/aLPhxpziaDOSmHIzO0NJ6RyvD4B6BmoMSrZAX1/SehoNBbGjswv
	 /7u9T51zITEoxySCdDDB8WCI0FZfXa/W2bE8ZErxNxMFUsRy1lOBY9mY/S+GoQP0O927/
	 UIwMy3FXq4IiHX/CKPSfYSnpUlh2kenB+cHyqUMJ/oMdn1dBAPugbQ1aHjt4bm2wtEQgv
	 gQidMW++/EtiLEz1wEbLDyGwNczqaiN4UQUYurmnJx2QURJ4zq/hGnL8yD1mxnjXb6uOs
	 /DK+sK/OpkFYIfB+i5IetM5uCE06bRUReBa4Sz8RTgFQLYe4Fq5hos8xSm373uDN7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C07vcNie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3C2606A32D;
	Tue,  8 Dec 2026 01:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C07vcNie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6941D1F0092B;
	Tue,  8 Dec 2026 01:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691624;
	bh=sSPhz5uuBa8bom3bVjgK13DDSH1kjqMSMNRrFjAza14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C07vcNie7qsIXTv7iQ3Ipy0TQyMDnM4hUSRMvJQv6+FmZGjX9ax46BcxeDBSe+wCe
	 7tHT9XkXzEregw7yK3KDsJwjQNqgKU7KUAmvrR/C6FnWUraBoekMOR1ngvOsfg0Hkm
	 ObgzMZSVQhQQYqvN86z8MHk9kFAuh++VlE9V6L67+wcgSOYIg+97qJkGaoasX66dFt
	 o8BeKo4147/fJLzkhy2bB1Z9NFnU9KONv96Yz+Iu4PG6qbe3Jh+4akF2Wxq/z8/sDi
	 h3Kx8qHnDV23JnV7WRpLDWUx21U+33iU1eglJgvB7yv6fBamxz0XrnxK8D7O6gMApR
	 q8r8xw9aHcqzg==
Message-ID: <sashiko-outbox-255506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 10/12] net: bpf_nic: mlx5: Bring up the
 firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-11-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-11-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:00:24 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: bpf_nic: mlx5: unbounded reclaimed page count in
  mlx5_reclaim_pages()
- [Medium] net: bpf_nic: mlx5: MLX5_EMBEDDED_CPU checked before
  mlx5_wait_fw_init()
- [Medium] net: bpf_nic: mlx5: arena VA and page/IOMMU leak on runtime
  dma_alloc() error
- [Medium] net: bpf_nic: mlx5: heap_init() frees 1008 MiB arena in one
  IRQ-off walk
--

commit 54be46c0b9530d2f6ede0cc679766d68e1d5beb5
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: mlx5: Bring up the firmware

This commit adds the initial mlx5 BPF NIC driver with firmware command
queue handling, page management, event queue polling, and
probe/remove/service lifecycle callbacks.

> diff --git a/drivers/net/bpf_nic/progs/mlx5.bpf.c b/drivers/net/bpf_nic/p=
rogs/mlx5.bpf.c
> new file mode 100644
> index 0000000000000..c1d02b29f31f8
> --- /dev/null
> +++ b/drivers/net/bpf_nic/progs/mlx5.bpf.c
> @@ -0,0 +1,1018 @@

[ ... ]

> +/* Make sure that free_pages[] has at least @npages */
> +static int mlx5_reserve_pages(struct bpf_nic *nic, u32 npages)
> +{
> +	u8 __arena *mem;
> +
> +	if (npages > MLX5_MAX_FW_PAGES - mdev->fw_pages)
> +		return -ENOMEM;
> +
> +	while (mdev->num_free_pages < npages) {
> +		mem =3D dma_alloc(nic, MLX5_FW_CHUNK);
> +		if (!mem)
> +			return -ENOMEM;
> +		for (u32 i =3D 0; i < MLX5_FW_CHUNK; i +=3D MLX5_ADAPTER_PAGE_SIZE)
> +			mdev->free_pages[mdev->num_free_pages++] =3D
> +				cpu_to_be64(dma_addr(mem + i));
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can repeated runtime dma_alloc() failures here exhaust the arena address
space and leak pages and IOMMU mappings?

Unlike probe-only allocations, mlx5_reserve_pages() runs at runtime from
mlx5_handle_event() -> mlx5_give_pages(), where -ENOMEM is ignored.  In
driver.h, heap_alloc() advances heap.next before bpf_arena_alloc_pages(),
so each failure permanently burns 1 MiB plus a guard page of arena VA.

If bpf_nic_dma_map() fails partway through a chunk, it returns without
unwinding the already-mapped pages in nic->dma_pages and the IOMMU, and
dma_alloc() does not free the newly allocated arena pages.

[ ... ]

> +/* The firmware can return fewer pages than @npages */
> +static int mlx5_reclaim_pages(struct bpf_nic *nic, u32 function, u32 npa=
ges)
> +{
> +	void __arena *out =3D &mdev->pages_cmd.out;
> +	void __arena *pas =3D MLX5_ADDR_OF(manage_pages_out, out, pas);
> +	u32 n, claimed;
> +	int err;
> +
> +	while (npages) {
> +		n =3D min(npages, MLX5_CMD_MAX_PAGES);
> +		err =3D mlx5_manage_pages(nic, MLX5_PAGES_TAKE, function, n);
> +		if (err)
> +			return err;
> +
> +		claimed =3D MLX5_GET(manage_pages_out, out, output_num_entries);
> +		mlx5_push_pages(pas, min(claimed, n));
> +		if (claimed < n)
> +			break;
> +		npages -=3D n;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can mlx5_push_pages() underflow mdev->fw_pages and write past
mdev->free_pages[] here?

mlx5_handle_event() passes the negated firmware-supplied eqe->num_pages
directly to mlx5_reclaim_pages(), and claimed is clamped only to the
batch size n.  If misbehaving firmware returns more pages than
mdev->fw_pages, mlx5_push_pages() wraps mdev->fw_pages near UINT_MAX.

That wrap defeats the MLX5_MAX_FW_PAGES - mdev->fw_pages check in
mlx5_reserve_pages(), allowing writes past mdev->free_pages[] and making
mlx5_reclaim_all_pages() spin for the full MLX5_RECLAIM_MS timeout.

Clamping reclaimed pages against mdev->fw_pages and the remaining
capacity of mdev->free_pages[] would preserve the invariant.

[ ... ]

> +/* Wait for the firmware, and set up the command queue */
> +static int mlx5_start_cmds(struct bpf_nic *nic, void __arena *cmdq)
> +{
> +	u32 val =3D mlx5_read(nic, MLX5_ISEG_INITIALIZING);
> +	int err;
> +
> +	/* Refuse to run on the CPU of a BlueField: function 0 is the host */
> +	if (val !=3D ~0U && (val & MLX5_EMBEDDED_CPU))
> +		return -ENODEV;
> +
> +	err =3D mlx5_wait_sw_reset(nic);
> +	if (err)
> +		return err;
> +	err =3D mlx5_wait_fw_init(nic);
> +	if (err)
> +		return err;

[Severity: Medium]
Can this MLX5_EMBEDDED_CPU check be bypassed right after a PCI function
reset?

bpf_nic_reset() calls pci_reset_function_locked() immediately before
ops->probe(), when BAR 0 can transiently read ~0U or firmware still has
MLX5_INITIALIZING set.  If val reads ~0U here, mlx5_start_cmds() skips
the check, waits for firmware init in mlx5_wait_fw_init(), and never
re-checks MLX5_EMBEDDED_CPU.

On a BlueField-3 embedded CPU PF (which shares PCI ID 0xa2dc with the
host PF), probe would then proceed to issue HCA commands targeting
function 0 instead of returning -ENODEV.  Moving this check after
mlx5_wait_fw_init(), as mlx5_core does in mlx5_function_enable(), ensures
the register has settled.

[ ... ]

> diff --git a/drivers/net/bpf_nic/progs/mlx5.h b/drivers/net/bpf_nic/progs=
/mlx5.h
> new file mode 100644
> index 0000000000000..3a0848fdcdbb6
> --- /dev/null
> +++ b/drivers/net/bpf_nic/progs/mlx5.h
> @@ -0,0 +1,264 @@

[ ... ]

> +#define HEAP_END	BIT(30)		/* the firmware can take half of it */
> +#include "driver.h"

[Severity: Medium]
Does raising HEAP_END to 1 GiB cause heap_init() in mlx5_probe() to hold
IRQs disabled for tens of milliseconds on reset?

heap_init() frees [HEAP_START, HEAP_END) (258,048 4K pages) in one
bpf_arena_free_pages() call.  Since range_tree_clear() returns 0 and
arena_map_alloc() pre-populates leaf PTE pages, arena_free_range() walks
all 258,048 PTE slots under raw_res_spin_lock_irqsave(&arena->spinlock).

After a reset with up to 512 MiB of firmware pages populated, clearing
those PTEs with IRQs off and running the subsequent lock_page() and
__free_page() loops without cond_resched() can stall timers and hardirqs
on that CPU.  Even initial probe issues a broadcast flush_tlb_all().

Freeing only [HEAP_START, heap.next) when heap.next is non-zero, or
chunking arena_free_range(), would bound the IRQ-off time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D10
