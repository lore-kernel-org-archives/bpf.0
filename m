Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639527;
	b=DP0vuY5bQ63/ZGWgsTsdE962cVJh2gez83MWFHli44ecM4p4ISJ6CATRI20r/Yhiuyu3
	 KkoK4a3pUoYqzWkWbQlqYmEewB/l/ftG0ZVVXGIVYqQ0kHGDSuJplSY/EXGsEaDHKMpYF
	 GPo+wjSO0O0Qy1AfEKvmF4lAV6zxmw4KQeDTVWi12FXc5/XS1yy2bek1jMR3hCzhfvEko
	 u+dxtqXgFHjrUZDGbIIYm5x+tANMuVsxx9ljTDqjJBTyk5399jBJgI1E1lTDfDNwBFkgf
	 iDHSq3FdTAtFkpTBPFHTqRJl0IUgNjAue/v/Tdk1LNew8sIRxdx7Hms9JhUpafkO73Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mhXX4uyL9fMUBq5OnjkXS9eLGGyS3lnHrrlBgDDDn0k=;
	b=HmNH9o2GMQlOuFRfi5euee7ncaP4dupwy3k5aIgGWK1nwISoH7iSdyBjSs6yagm8gBAc
	 d+17Qff/z1Z/G18Om4HnFUy6qhpgJV/ZORcxbVmBw7jPTi4wUfULtCO9TJp4y5RqMNx+H
	 oSYscE693xWYx2A+g7WMhDvj9KgMz2C/6whVY7Kb1avaiyEyT3SNGTmaJ82JJINtuau2B
	 KfXmxXql4pBEGSBoBT/24eejZ9ZC3FarfyzDTlwYkhz7E043SALCPJiBMzUENCvqjk8dM
	 bAXYXxPmnmrhp6eJ+JBo1GclrkRib3QkJf+YKIz5ts1V4DiURB/exD5eIrfL5OPa3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJZxe44v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC91606A31D;
	Mon,  7 Dec 2026 10:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJZxe44v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999A11F0093B;
	Mon,  7 Dec 2026 10:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639527;
	bh=mhXX4uyL9fMUBq5OnjkXS9eLGGyS3lnHrrlBgDDDn0k=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bJZxe44vrmZPvlM0yd9lhfOHBNtQK/hLsgGP6qI0D4rxzl3/WvJgs7pKgQFsAJNPz
	 +jOC61Pipe/lFrsF3BxYztZvlxC2WidaOZQxscB3wKzGO7bN+9OFdxp3Z/tgMEOgM3
	 hEulv6vKLquD1uhMZ3lczZbKLgC7yAEG45oOokZmmLJjqYbgUBQ/7QHUrwfpHJSYtO
	 5gzzuQSIdNnKNq5SJcLXqeEnBEnL75JvI78KVQJsQPvi6LBLmNvCJc3lrmtCtTSahZ
	 TQ5XVnuLVIB/YaGvHvIJ3nwKybf2PIQO+SA6Oyqt1F53T63bK7T6c5ncHGbslJSSJM
	 +7DHnCWcl1hCQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 michal.kubiak@intel.com
Subject: Re: [PATCH net v4 1/5] libeth: xdp: Count completed XDP_TX buffers up
In-Reply-To: <179648385109.3146.5021762353826565156@kernel.org>
References: <20261204142030.626820-2-bjorn@kernel.org>
 <179648385109.3146.5021762353826565156@kernel.org>
Date: Mon, 07 Dec 2026 11:32:03 +0100
Message-ID: <87zeuhxty4.fsf@all.your.base.are.belong.to.us>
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

Oh my... back to v3.

netdev-bot+sashiko@kernel.org writes:

> [Severity: High]
>
> The counter is exact now, but can idpf_xsksq_complete_slow() tell non-XSk
> XDP_TX frags apart from XSk xmit descriptors?

[...]

> For a frame with m frags, would the XSk completion ring producer move m
> entries past what was reserved?

Yes, I think so. libeth_xdp_tx_fill_buf() sets a type only on the head,
so the frags of a non-XSk XDP_TX frame are EMPTY, and the XSk slow path
counts them as XSk completions. This patch is not needed for that. Today
the slow path runs on every completion after the first XDP_TX, so it can
already happen.

> [Severity: High]
>
> Can xdpsq->xdp_tx still drift when a non-XSk XDP_TX frame is only partly
> sent?

[...]

> Each such event leaves the u32 xdpsq->xdp_tx lower by the number of missi=
ng
> frags. On an XSk XDPSQ, could xdp_tx then read 0 while that many XDP_TX
> buffers are still in flight?

Yes. With the sign fixed, a short frame can bring the count to 0 early,
and idpf then takes the fast path with XDP_TX buffers in flight. That is
worse than today, where the count only grows and the fast path never
runs.

So I'll drop this patch from the series. The in-flight count on a mixed
idpf XDPSQ needs more than the sign. The frags of non-XSk frames need a
type, short frames must count only what was sent, and the queue must be
cleaned by the right routine. That is an idpf/libeth fix on its own, and
it needs testing on idpf, which I don't have. Intel folks, could one of
you take it?

The rest of the series does not depend on this patch. The next patch
keeps the old sign, and only stops libeth from reading the shared info
at the bulk flush.

> [Severity: High]
>
> This is a pre-existing issue and was not introduced by this patch. Can an
> XSk-mode idpf XDPSQ be cleaned by idpf_xdpsq_complete() instead of
> idpf_xsksq_complete()?

[...]

> Does that hand a struct xsk_buff_pool to the DMA API as a struct device?

From reading the code, I think it can. In struct idpf_tx_queue, dev and
pool share a union, and idpf_xdp_tx_prep() calls idpf_xdpsq_complete()
in both modes. This series does not touch it, so I'll leave it for the
idpf folks, together with the fix above.


Bj=C3=B6rn

pw-bot: cr
