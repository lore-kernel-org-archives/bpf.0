Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728096;
	b=bRWEc3kaX2vO+jBLq1fwQMUswg8t+yuSA8j6vRScS++BUNSZNCRyhIFo2ucRCqG5/1Gf
	 hg8BKeNAZQD7evXFS2khC0i/zdWyatPQzlMqV4MKNqlLw49NhHaw7+4JZ/+g8vTtfcBP7
	 3JJX95q5JVjgrduFmL4ekGnT4p8StfehcktrLSdHY2uSPMIs55ZxIJF4JXM20ks+k0AB8
	 qrXVKj//zWuIsQlu5BtKOaFQynfqpUSm1agPctV/KUhvqZpA77gs6Q35lkROK5BMzf+Y6
	 Vw6KoDvhrtOSbm1b4uMQUttuH0nKgLJAF3Z0UZcUqztKonZNc1qKRIT5C2NPMRMsIvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728096;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/jF4A7Fdwe+gPHaenTpDq3uPQB0NLAdPPEDMx8Emv3E=;
	b=zoPe3nFHgCjVTYqiuiFnIoAJsTbt8wVOxAVQwEAdVaJQjrbchr8ocXJR2WdSNE1bOcEi
	 kmxP+HZUJwnwA900f1UuCMPmhFcR5TM5jH9vRlyS58ZzpylXNrSzwJ6Wuf7EvYTyffroV
	 4PxhBBM1wYG0Jj0hicyUehB+wGbIoYtRSxNOVBN6LZqlR3Z/3mb9CxHbfInyVvAlD4iSJ
	 AcJr8fmCy1na2CZMxBsM9iR59Lkoawyom1tUJ5DkJEeuGBlxXrWRgya2UVxz0pEBrg6h5
	 vE33w2KKVRIvlXlTuU0iWSzRHn2UnQzu8OGlOQt5Me3w+arR/MiWSVxPMGy86AftenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idO30+6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70BC606A33E;
	Sun, 20 Dec 2026 00:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idO30+6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED83E1F000D9;
	Sun, 20 Dec 2026 00:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728096;
	bh=/jF4A7Fdwe+gPHaenTpDq3uPQB0NLAdPPEDMx8Emv3E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=idO30+6w7WUbxwDLOb0ftw24dB6WFwhkY1c1WTg+datYKkLf6D6dLtMsZ8311sIOG
	 fBANr6A8WQopV43FibMCWVKmm7CgFsEeHeYuy3QGunD8AZU/TMkM12+Y/xjzchNQoB
	 +lSoL5+l53EbJk4E8rd9DwzfsdMEFBJZyfEojcgrEHsWtTp4qDiL+kw3mFC2E/sHU6
	 dybXtmJ/SsAZ6GDPcCef/e4eqhe7pa5QuBGsm2l/6wvaWk7AD1c4eFWC2DIpyBHJTU
	 yS5nz/nm+MP0l8YiuU1vSzZbjZem4qSqKnqCPo3GC/lb1qcCbeYIuXiZ+BHr0T2FX2
	 3eSUfqH2UJjbQ==
Subject: Re: [PATCH net-next 1/2] xsk: Give zero-copy multi-buffer pools the
 whole chunk
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 andrew+netdev@lunn.ch, shuah@kernel.org, dtatulea@nvidia.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, horms@kernel.org,
 sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, linux-kselftest@vger.kernel.org
Date: Sun, 20 Dec 2026 00:54:54 +0000
Message-ID: <179772809450.3147.5033917746203754862@kernel.org>
In-Reply-To: <20261218081905.831289-2-bjorn@kernel.org>
References: <20261218081905.831289-2-bjorn@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message lists the user-visible effects of moving
  xdp_data_hard_end() to the chunk end for buffers with…

--

xsk: Give zero-copy multi-buffer pools the whole chunk

Zero-copy multi-buffer XSk pools no longer reserve skb_shared_info
tailroom, because the shared info now lives in the buffer pool.
xdp_data_hard_end() becomes an inline function that reserves no tailroom
for buffers with XDP_FLAGS_SINFO_EXT. The UMEM headroom limit also stops
counting the shared info.

> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index d0269a995b16e..0524027669882 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h

[ ... ]

> @@ -188,13 +189,19 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,

[ ... ]

> -#define xdp_data_hard_end(xdp)				\
> -	((xdp)->data_hard_start + (xdp)->frame_sz -	\
> -	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
> +static __always_inline void *xdp_data_hard_end(const struct xdp_buff *xdp)
> +{
> +	u32 tailroom = SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
> +
> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
> +		tailroom = 0;
> +	return xdp->data_hard_start + xdp->frame_sz - tailroom;
> +}

[Severity: Low]
This isn't a bug, but should the commit message also mention
bpf_xdp_pull_data()?

The message lists the other users whose limits change:
bpf_xdp_adjust_tail(), the UMEM headroom check, XDP_PASS, XDP_TX, devmap
and cpumap. The bpf_xdp_pull_data() kfunc in net/core/filter.c also gets
its tailroom from xdp_data_hard_end():

net/core/filter.c:bpf_xdp_pull_data() {
    ...
	void *data_hard_end = xdp_data_hard_end(xdp);
    ...
	tailroom = data_hard_end - xdp->data_end;

	delta = len - data_len;
	if (unlikely(delta > tailroom + headroom))
		return -EINVAL;

	shift = delta - tailroom;
    ...
}

xp_init_xskb() and the alloc path set XDP_FLAGS_SINFO_EXT on every XSk
buffer. On zero-copy multi-buffer packets, the kfunc can now pull frag
data into the last SKB_DATA_ALIGN(sizeof(struct skb_shared_info)) bytes
of the head chunk.

As a result, it moves less of the head with memmove(). It can succeed
where it used to return -EINVAL. It also copies and frees more frags
through bpf_xdp_shrink_data().

The new behaviour looks correct, since that region belongs to the chunk.
A BPF program can still see a different head and frag layout, though.
Could this kfunc be added to the list of changed users in the commit
message?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218081905.831289-1-bjorn%40kernel.org
