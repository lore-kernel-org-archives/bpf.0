Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040274;
	b=skaqLZbs1tfpPt+amBFk86YuMw0Z6UMgLgAR2ZD0Xfly8Z2TDep4raGXcO1H4s4mmhCS
	 aXkjS8q/sQ8JLcQWhuspfaIWQlpM5anlFNpYfA6SSerzDXEhCbdPZfVTF1/8nfxevLv9h
	 c56DEWC7Cup7EttaolgHkMYYn26xJxFEIUmfS+EFwnGAMtxEkBt4nh7d0rmUacHAbmolZ
	 h/+RIpnJqzUHo2GcFS5uhtbAo2b+0Tjr0hg2DMZ3zG5LgxuqHIfq+2Pdxy4S4MqJxPfJ+
	 9gybd/ix5WdpRSYCiL4yRXDCgb8g2UgrIPlLn+2YYOQMqbEe7mEQZasfIJlCOaYLbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DzbqwW4JXJW3AAdWGxmBbmR4xHld/NFae+5WqSDMoF4=;
	b=iIWUcw22W6eWmSLnlGEOBZvzLxWDAEC9biCp+pOsJcCfENv1JRyJXbZ8qRG0HOPnNvnv
	 fcyMiI/+jkzMkkjnctQN0iY9lVOs4/+FQkK/4iMzzZd2tBX2B+BL4RzlVFVj2NjJ4eaSu
	 oKZq+APg7pETFrJvf1axh4WHSta4RcBUECrpQL3tDvvSpV3kCc5bhd5AmBn8ZDCmhOA9j
	 sppNnEsgxAeSZQX7oJ0cA/meHybTYKzcRDFsAm4jG3z8DMG8wr1drezLAYZJoSotVx2MJ
	 3/BXDeG6XSJlQCfxWMU/iByUUoGNQwkYTlwUk/kHReOWMhhkgHMOpmkjSra0dY3k6oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R91Gtvyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA7E606A31C;
	Mon, 30 Nov 2026 12:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R91Gtvyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2913D1F0089C;
	Mon, 30 Nov 2026 12:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040273;
	bh=DzbqwW4JXJW3AAdWGxmBbmR4xHld/NFae+5WqSDMoF4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=R91Gtvypq+UpGo+AzsFgfRQSfMmfPpmHh+jCEuRkjdXN93YoBRYQKjHkpmvf2PBzL
	 Ww+LJ1+BVn6nY1mlCunYFV0eps1KdFGGBIX9DhUIIAnQyZWNe+jw4aUeDehLcOQPQO
	 OTtBV2HHecA+zPS391RpazlJg4rnx/m3WiKdf2Ut5zw30eIEdKiVXAE2Ne4OUaweUM
	 GALUuRBjpdaDvspahz0U9eAnEb212U77sIoj413EDpNa39SlNLIJSaLD6PyQmZ68DA
	 PrTq+wV5xpvjsH/yp2OLHiY+FxAJ7tVusa3MutcFMud7FC1T8eNwmOkusYEoUhWHLS
	 Z+oRvIvk2aKuQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, shuah@kernel.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, horms@kernel.org, sdf@fomichev.me,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 larysa.zaremba@intel.com, tushar.vyavahare@intel.com,
 kerneljasonxing@gmail.com, bastien.curutchet@bootlin.com,
 colin.i.king@gmail.com, intel-wired-lan@lists.osuosl.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/3] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
In-Reply-To: <179587889144.3135.7516970201926139253@kernel.org>
References: <20261127142131.3527737-3-bjorn@kernel.org>
 <179587889144.3135.7516970201926139253@kernel.org>
Date: Mon, 30 Nov 2026 13:04:30 +0100
Message-ID: <874icy1q5t.fsf@all.your.base.are.belong.to.us>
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

> [Severity: Low]
> This isn't a bug, but bpf_xdp_adjust_tail() in net/core/filter.c still has
> this comment above its linear grow check:

[...]

> Should that comment be updated as well?

Yes, will fix.

> [Severity: Critical]
> Can this overflow the skb_shared_info of the skb built by
> xdp_build_skb_from_zc() in net/core/xdp.c?

[...]

> Should truesize be sized from (data_end - data_hard_start) +
> SKB_DATA_ALIGN(sizeof(struct skb_shared_info)), or should the copy be
> bounded some other way?

You're right. It already happens for single-buffer pools, which give the
device the whole chunk (Cl=C3=A9ment reported that case earlier [1]), and
this patch extends it to multi-buffer pools and to tail growth. I'll add
the apatch in front that sizes the skb head from the data, as you
suggest, and gives a head that does not fit a page its own allocation.

[1] https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.co=
m/

> [Severity: High]
> A related question: can the LARGEST_ALIGN(len) copy in
> xdp_build_skb_from_zc() now read past the end of the UMEM chunk?

Ya. The same new patch copies the exact length, for the head and the
fragments. The new patch fixes those.

> [Severity: Low]
> This isn't a bug, but struct xsk_buff_pool documents this section as
> "Members only used in the control path first.". The data path members
> start at the cacheline aligned fq.

[...]

> Would it fit better with the data path members?

I'd keep it next to xskb_list, which tracks the same packet and is also
used on the data path.

> [Severity: Medium]
> Does the shared info flag really stay for virtio_net in zero-copy
> mode?

[...]

> Should xp_alloc() and xsk_buff_set_size() set XDP_FLAGS_SINFO_EXT
> instead of only keeping it? xp_alloc_batch() would need the same
> treatment, since virtio_net allocates through it. Alternatively,
> should buf_to_xdp() clear only XDP_FLAGS_HAS_FRAGS?

Good point. In the next version every buffer gets the flag when the pool
is created, and set again.

> [Severity: Medium]
> Is there a window here where a head already has XDP_FLAGS_SINFO_EXT and
> the new rxq, but rxq->ext_sinfo is still NULL?

[...]

> Would storing rxq->ext_sinfo before publishing rxq on the heads, with
> release/acquire or WRITE_ONCE() ordering, close this window? Requiring a
> quiesced datapath here would also work.

Yup. As the flag is set at creation, xp_set_rxq_info() no longer touches
the flags. I'll fence the stores rxq->ext_sinfo in the next version.
Switching the queue under a running NAPI is older than this series.

pw-bot: cr


Bj=C3=B6rn
