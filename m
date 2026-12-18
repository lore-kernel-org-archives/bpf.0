Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584942;
	b=3rfAJtPAPqluW1rdw8zE8q6ToyqcboodjtbSz4rHKDs9/CjpOMuLGpPcta2ZLjMWe5hv
	 Z50pWVbAhuXN70lrDskowFTh1IpQCKHOarYb8V2pUjRToBKKD50uS721NuCriGyb/RZIX
	 9//9jhLq6Ds4bARv4fryKyuZHoZWDfXPvNd0J7VGl3OsdikR9Vt6Qy0fRmn8i1EVKqGXQ
	 iGSDHlmj3tSfSZiJi4iGw7MO7lyTX3N2QiUbZJ3RPXnEvb2P54bqBPqoUt7XaB6wsTNap
	 G+PJluu0uDMpiTsW3uoR/NoaVusRanip82dl/lHn6loLnCAnzbsdNU8DjUdktr7gNdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3iE0VdLm4X0ep+eo+sgXdBpUd2F5YuBcAkPySnNpseg=;
	b=d35C3CEvl0sV4LRxppRk0tmskFr9n+r2paaR9K/S2uQkktnP1qji4cMQGD7xC/jMZwR+
	 /3GbcvmfiYjjMkdXyvpNk7goKm+KV8ZIrMIbjiGAuuHntdXSJl02BL+WRkCnzE3P1spmp
	 9XBRXU36HtjiKMit1+ceZU5016fY/n3z7JZHiqgdCNr2TnA8WwTvJQol+hKUbaaR18aYe
	 1HqFbDtxhSF8XPqgOJSjiw0T1ODXhHvcpYxvzMPBEe+20r3i1yUzkPuoMsvaI+J88SCsK
	 XJ1Rwf3mz9Mo/+UEds7PZHTzUg4ty0WO8aeoStj38ELHSBAaUWyrez6a82006ON1GvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wk/4CkR8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E614606A332;
	Fri, 18 Dec 2026 09:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wk/4CkR8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64E5A1F000DA;
	Fri, 18 Dec 2026 09:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584941;
	bh=3iE0VdLm4X0ep+eo+sgXdBpUd2F5YuBcAkPySnNpseg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Wk/4CkR85a7uI5Y14YSlSAmojUXrvEaATUDZuqvTmCXuTARLeTlwC7i/Pz2AcU8lO
	 lMjEPDMCVeaxWxVnz1jtV2Zo8C2tsAA3JrabGEQWjjAV3Ai92sFvCX8vIqzdFrQh+Z
	 0DTk+WLsL8Td+Fz63dhuMYg5M69131BBdnVBtsUVeABDWqzNV1LgtCHyUlTzqAUWpG
	 74ZocZMZ+JeBqG9/bit+oqHUtx1w0Bt5/bW9qqxEFFiaK0WMFW9m+0aY7TrDc0BMBu
	 wR3OcewhpTrpf0L2ot5T7PRFC2lHhliLXB0CXNONm0nvfpSSL4ivHejqUyO2R304wJ
	 Az5P/FJ2vvzig==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 aleksander.lobakin@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 sdf@fomichev.me, horms@kernel.org
Subject: Re: [PATCH net v2] xsk: use pinned UMEM pages for zero-copy Rx frags
In-Reply-To: <179754629455.3147.9179560257079764002@kernel.org>
References: <20261216102400.1409776-1-bjorn@kernel.org>
 <179754629455.3147.9179560257079764002@kernel.org>
Date: Fri, 18 Dec 2026 10:08:58 +0100
Message-ID: <877bh7ot05.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] The Fixes: tag understates which kernels have the bug.
> - [Medium] With CONFIG_HIGHMEM, the new fill-time check rejects every
>   fill-ring entry of a zero-copy multi-buffer pool whose UMEM page is=E2=
=80=A6
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but mlx5 has the
>   same kind of virt_to_page()-on-UMEM-vmap crash, and this fix does not=
=E2=80=A6
>
> --
>
> xsk: use pinned UMEM pages for zero-copy Rx frags
>
> xsk_buff_add_frag() now looks up the pinned UMEM page in umem->pgs[]
> instead of passing a vmap() address to virt_to_netmem(). A new helper,
> xsk_frag_mapped(), requires lowmem pages and adjacent linear addresses
> for a frag that spans two pages. Multi-buffer zero-copy pools run this
> check during fill ring validation, and other pools run it when each frag
> is added.
>
>> Fixes: 51205f841a49 ("xsk: make xsk_buff_add_frag() really add the frag =
via __xdp_buff_add_frag()")
>
> [Severity: Medium]
> Does this Fixes: tag point at the commit that introduced the problem?

No, Olek pointed out the same. ice and i40e have called virt_to_page()
on the vmap() address since v6.6. I'll have the next version point the
Fixes: tags at 1bbc04de607b and 1c9ba9c14658, and say that trees before
v6.14 need driver fixes.

[...]

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. mlx5
> also calls virt_to_page() on a UMEM vmap() address, and this patch does
> not change that code:

Right. The page is unused on the XSK path, but with CONFIG_DEBUG_VIRTUAL
the translation alone BUGs on XDP_TX from a zero-copy queue. xsk.py has
no XDP_TX case, so CI missed it. I'll send a separate mlx5 fix.

[...]

> [Severity: Medium]
> With CONFIG_HIGHMEM, will this reject every fill entry whose UMEM page is
> in highmem in a zero-copy multi-buffer pool?

Hmm, yes ...and it breaks single-buffer Rx, which worked before. A lazy
check is worse for these pools. A failing frag splits the frame, and the
tail arrives as a bogus packet.

I'll simply refuse multi-buffer zero-copy at bind if the UMEM has
highmem pages. The socket then falls back to copy mode, or fails if
XDP_ZEROCOPY is set. The fill check only has to handle page crossings,
and the aligned path is left alone.

pw-bot: cr
