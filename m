Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676433;
	b=tZ7N9KttsooV+d/Oje9DKBgXckBuGUmAw3aWrFjXSECwJclxemhMvBjfTmYQRptIxgaM
	 XSb+p6xPPmtstrxPAupPCkpwyuC0rKUJ4hZxHOODwahF0xj3CEvZIozNrLt7wxN6mKrit
	 lm3oZCS5gRNQr/yW7nw5V7p44aGsa4i05lAnq3WTlDedhNE0DLF/6JlYj2vB5CPqyqO66
	 p2ZDGmw+M/2//B1tX7gKHrSsIOC/0I8pl6GjK4MAuLLeh1A+ZWGHwLmCee4GyAdTPColT
	 usmqNCxjNI5TvoMtCprrhpTXxwKynmgfX0o/UbzZRG1yu7OaH7obgWaVofzRFk0xbOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676433;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XWc+HlN3+BLAhMvKM02Jw5U8jxjVNHR53zmAOIUtXvQ=;
	b=Ru//DojnC8RwU13ACWuukWzissQZ7TCovuAnXknI8LzDgFv4DMe/LtNPPluT/8VAoJpH
	 fHFpI/UCgdbs8KrcX0Wpefg8PtfoC0OBwrFlLquEL/P/bRmpgOsaAEtSEp1ZmtByLrbJY
	 +/bkECaCX462EH0S8wfTZISnkgBpluX1O9xReGS8+TMVMHOMgH+AUM6WzcRoTb0YGUXaF
	 Eic9c2HLDkEfwynmRYEL1GuD4AUnagdTvXQhdaevgGLlUgahs4a+x15BQ1cjQKAVTzbd3
	 mVlajIwPov/mYgoCoQuS06tDSz35f9kzz21YKFqm8dq5DfAaBHmeS1Ewbb8bUzFt56w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ2x+VbK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0BA606A31F;
	Thu, 31 Dec 2026 00:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ2x+VbK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46BEA1F000DB;
	Thu, 31 Dec 2026 00:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676433;
	bh=XWc+HlN3+BLAhMvKM02Jw5U8jxjVNHR53zmAOIUtXvQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aJ2x+VbK0ZP35zO4Cs9PD2T15K106VGd+kB+elBXOoFOgdUr0a1vNUftzsYh721E+
	 QKQOf5XGaJxKFpjhn1mPi/hHkJgsGgQefFmBPe7vGEIQP1Eyh2GD6Tr0eatVtxxUwh
	 W6q9unS0Lfxhk7dD8DnLFeIR5hGyScs8LKPnsqcwPYsGfAaisIBIKMtbab7FZhInUo
	 FsDr7d80eeT5XYBqyh74MUmDadgF7hloPEFrbmO+6MwS/K3IrHv9MEYEZG7IX6o9ZK
	 FvuxSUctceXxWbaYtIAvxA+Pbno6fI8A64TqPIM6+yg/z/7sBfm5SsLGHbHNxumFr/
	 2k9mLVQhOVWew==
Subject: Re: [PATCH net] xsk: don't expose the TX metadata address as a
 hardware timestamp
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 bjorn@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 00:20:31 +0000
Message-ID: <179867643184.2435140.6973859141635696613@kernel.org>
In-Reply-To: <20261228121924.1200-1-sbfmt06@gmail.com>
References: <20261228121924.1200-1-sbfmt06@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] xsk: per-packet slab alloc and locked free for 64-bit TX
  timestamp packets

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the only
  automated selftest covering the AF_XDP software TX completion…
- [Medium] This problem wasn't introduced by this patch, but on 64-bit
  kernels the generic (copy-mode) AF_XDP transmit path loses bit 0 of…
- [Medium] This problem wasn't introduced by this patch, but in the
  generic AF_XDP transmit path a descriptor with invalid TX metadata…

--

xsk: don't expose the TX metadata address as a hardware timestamp

This commit stops storing the kernel address of the TX completion timestamp
field in skb_shared_info, where it shared a union with hwtstamps and could be
read back as a hardware timestamp by a receiving socket. The pointer is moved
to struct xsk_addrs, which is now also allocated for packets that request a TX
timestamp.

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 1e9f243de05e6..c9a9b4e0816a6 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c

[ ... ]

> @@ -834,18 +835,35 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
>  	return xsk_addr;
>  }
>  
> -static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
> +static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr,
> +				       __u64 *tx_timestamp)
>  {
> -	if (IS_ENABLED(CONFIG_64BIT)) {
> +	struct xsk_addrs *xsk_addr;
> +
> +	if (IS_ENABLED(CONFIG_64BIT) && !tx_timestamp) {
>  		skb_shinfo(skb)->destructor_arg = (void *)((uintptr_t)addr | 0x1UL);
>  		return 0;
>  	}

[Severity: Medium]
Does this add a slab allocation and free for every timestamped packet on
64-bit kernels?

Before this patch, a single-descriptor packet with
XDP_TXMD_FLAGS_TIMESTAMP kept its address inline in destructor_arg and
never touched xsk_tx_generic_cache. With the added !tx_timestamp check,
each of these packets now goes through __xsk_addrs_alloc() from the
__xsk_generic_xmit() loop:

	xsk_addr = kmem_cache_zalloc(xsk_tx_generic_cache, GFP_KERNEL);

struct xsk_addrs is sized for MAX_SKB_FRAGS + 1 descriptors. With the
default MAX_SKB_FRAGS that is 160 bytes to zero, in a 192-byte object
once SLAB_HWCACHE_ALIGN is applied with 64-byte cachelines. A
single-descriptor packet only uses num_descs, tx_timestamp and addrs[0].

The completion side gets more expensive too. xsk_destruct_skb() calls
xsk_cq_submit_addr_locked(), which now takes the unlikely() branch for
each of these packets and frees the object with interrupts disabled and
pool->cq_prod_lock held:

	spin_lock_irqsave(&pool->cq_prod_lock, flags);
	...
		kmem_cache_free(xsk_tx_generic_cache, xsk_addr);

That free under the lock already existed for multi-buffer packets, but
it now runs for every timestamped packet, which lengthens the hold time
on a lock shared by all completions for the pool.

The changelog says the struct is allocated if a timestamp was requested,
but doesn't mention the cost. Was the impact on copy mode TX with
timestamps measured?

Could the kmem_cache_free() be moved after the spin_unlock_irqrestore()?

And is there a way to keep single-descriptor packets on the inline path,
for example by recording only that a timestamp was requested and
deriving the metadata pointer from the pool and the descriptor address
in xsk_destruct_skb()? If the allocation is the preferred trade-off for
a fix going to stable, could the changelog say so?

[Severity: Medium]
This isn't a bug introduced by this patch, but can the tagging in
xsk_skb_destructor_set_addr() lose bit 0 of an odd TX descriptor address on
64-bit kernels?

The address is stored with bit 0 set as a tag, and the reader always clears
that bit:

net/xdp/xsk.c:xsk_skb_destructor_get_addr() {
	return (u64)((uintptr_t)skb_shinfo(skb)->destructor_arg & ~0x1UL);
}

Neither xp_aligned_validate_desc() nor xp_unaligned_validate_desc() in
net/xdp/xsk_queue.h rejects odd addresses. In copy mode, a valid descriptor
with addr = 129 and no TX timestamp request would then be written to the
completion ring by xsk_cq_submit_addr_locked() as addr = 128.

The first descriptor of a multi-buffer packet looks affected in the same way,
when xsk_addrs_alloc() converts the tagged address:

	xsk_addr = __xsk_addrs_alloc(skb, xsk_skb_destructor_get_addr(skb));

With this patch, packets that request a timestamp keep the full address in
xsk_addr->addrs[0] and complete correctly, while packets that don't request
one still get the altered address back.

Should odd addresses also use the allocated struct xsk_addrs?

[ ... ]

> @@ -921,11 +939,11 @@ static void xsk_cq_cancel_locked(struct xsk_buff_pool *pool, u32 n)
>  INDIRECT_CALLABLE_SCOPE
>  void xsk_destruct_skb(struct sk_buff *skb)
>  {
> -	struct xsk_tx_metadata_compl *compl = &skb_shinfo(skb)->xsk_meta;
> +	__u64 *tx_timestamp = xsk_skb_destructor_get_tx_timestamp(skb);
>  
> -	if (compl->tx_timestamp) {
> +	if (tx_timestamp) {
>  		/* sw completion timestamp, not a real one */
> -		*compl->tx_timestamp = ktime_get_tai_fast_ns();
> +		*tx_timestamp = ktime_get_tai_fast_ns();
>  	}

[Severity: Medium]
This is a pre-existing issue, but would the automated selftest notice if this
write in xsk_destruct_skb() were skipped?

complete_tx() in tools/testing/selftests/bpf/prog_tests/xdp_metadata.c only
checks that the value is non-zero:

	ASSERT_NEQ(meta->completion.tx_timestamp, 0, "tx_timestamp");

In struct xsk_tx_metadata, completion.tx_timestamp shares a union with
request.csum_start, request.csum_offset and request.reserved.
generate_packet() fills those bytes in the same metadata before sending:

	meta->request.csum_start = sizeof(*eth) + sizeof(*iph);
	meta->request.csum_offset = offsetof(struct udphdr, check);

If the kernel never writes the timestamp, the leftover values (34 and 6) are
still non-zero and the assertion passes. The test therefore can't confirm that
timestamps are still delivered now that the pointer lives in struct xsk_addrs.

The manually run tools/testing/selftests/net/xdp_hw_metadata.c has a similar
non-zero check in its complete_tx(), and its ping_pong() also sets the
overlapping checksum fields.

Could the selftest compare the value with the original request bytes, or
require it to fall in a plausible CLOCK_TAI window around the send?

[ ... ]

> @@ -1185,7 +1205,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
>  
>  			if (desc->options & XDP_TX_METADATA) {
>  				err = xsk_skb_metadata(skb, buffer, desc,
> -						       xs->pool, hr);
> +						       xs->pool, hr,
> +						       &tx_timestamp);
>  				if (unlikely(err))
>  					goto free_err;

[Severity: Medium]
This is a pre-existing issue, but can a descriptor with invalid TX metadata
block the TX ring here?

xsk_skb_metadata() returns -EINVAL when XDP_TX_METADATA is set but
pool->tx_metadata_len is 0, when the metadata flags are invalid, or when the
checksum offsets are out of range. xp_unused_options_set() in
net/xdp/xsk_queue.h accepts XDP_TX_METADATA without looking at
tx_metadata_len, so the first case does reach this code.

The free_err path in xsk_build_skb() treats every error except -EOVERFLOW as
retryable and doesn't release the descriptor:

	} else {
		/* Let application retry */
		xsk_cq_cancel_locked(xs->pool, 1);
	}

__xsk_generic_xmit() then exits before its own xskq_cons_release():

	if (err != -EOVERFLOW)
		goto out;

The next sendto() or poll() reads the same descriptor and fails again, so
valid descriptors queued behind it are not sent. With tx_metadata_len equal to
0, a retry can't succeed unless the application rewrites the ring entry it has
already submitted. The rejected descriptor isn't counted in invalid_descs
either.

xsk_build_skb_zerocopy() passes the same error back for IFF_TX_SKB_NO_LINEAR
devices, so that path appears to behave the same way.

Should -EINVAL from xsk_skb_metadata() consume the descriptor and count it as
invalid, rather than leaving it at the head of the ring?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228121924.1200-1-sbfmt06%40gmail.com
