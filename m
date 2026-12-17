Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514937;
	b=0eKn9jYXrMIpDXQXVbQYeYTOTflcM7nvf2RGSGvG59VoExbY+jx6fw4HU9rJ/XeATRkf
	 o2mVbTY3PcV/c3FvJnrFMOyXU3g1CerVUzJ3dtIrI1Mjq/Sw7B1kP+Bb6SNeuZ/qy86CX
	 Jdg2OOXSWe44W+3pid11S3I34jOiOIeXJyT8IwDOX9oaakkueQNfmQgiFe6/H4jD9pCNR
	 bMivgZFCb6u1/5HL4dNUouoV+yfVIQ7kSzlZQX/KgBKx3Zp1eMmqWfoM0QxKJBpMeddgh
	 zD48wjZnJwi6kR2uD93T2y/Wq4n5NblT0bCf+raxxKHimM0svFmzAftpDTod4tQl3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514937;
	h=Received:DKIM-Signature:From:To:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h6DEdui2zfuRDoJtKwFrMVncBNtX8bWFVyezmOCLoP0=;
	b=N5Y4YV4nHGqZ6m3ugJ45QU09I8m+N6LPUe4F8cNtpZol6qMU/aGlkgxYgVNm3tlnq3wp
	 koxb0ZMLZRsagyJAaWoQjq+oTeQaC1lCnWbsH2q2P4U0getvNYzwTDi5k1izSspsKh1rP
	 53vF1V6ntCFykr0njHrh36wHs1CfF4BMKvJ+ir90BZa5YIP2zhlJw8LVvrifgMLOaQR6l
	 lHlNm15SFJOrAWH+616FbwNPPVjIrTteLmndb2jPMR15nw9xw3sR7XekrDHVuERd1v6y6
	 UTayWBGAWCSU88jCZ4xdshEZKCzkrwiy9fCiX0Q9nh6s66SNoY3dCOED8PK6TYqt4UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zt81P1vB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15B8606A68D;
	Thu, 17 Dec 2026 13:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zt81P1vB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0C01F01565;
	Thu, 17 Dec 2026 13:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514937;
	bh=h6DEdui2zfuRDoJtKwFrMVncBNtX8bWFVyezmOCLoP0=;
	h=From:To:Subject:In-Reply-To:References:Date;
	b=Zt81P1vBZfF3SxOypzPpMjIdz7lWl2lGe6Tz0oQvwJwysXGoPm9NCfyhHvFJ7iuLz
	 CpERKYGpR3hFlUH+WVfU9MPBJfm0tqCSC1ib9xlm8ZFWnDNrzlWDwuPk7nfsgbef5e
	 lycmtDVwdBp9yS10duzV1xaC2DkcVw96wRJBpSYJAv37vw4dub2ocrjwt0C6DbuP3E
	 AGy1312RvxpZHAWWdYXZos7S81Xmxy1rnHy8YqyhdPKxjC9fJemh4p6rL5Wr0P/WYJ
	 /ZSvA5AlMaLxF6CwlfouIdLwUydDlQQMSMK+TGk9FVf/dz5GKL+mmeevSIoi2o3W/p
	 W1e2ZmvCmnqng==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
Subject: Re: [PATCH net v2] xsk: use pinned UMEM pages for zero-copy Rx frags
In-Reply-To: <sashiko-outbox-275045@kernel.org>
References: <20261216102400.1409776-1-bjorn@kernel.org>
 <sashiko-outbox-275045@kernel.org>
Date: Thu, 17 Dec 2026 14:42:14 +0100
Message-ID: <87o6akowg9.fsf@all.your.base.are.belong.to.us>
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

sashiko-bot@kernel.org writes:

[...]

> [Severity: Low]
> Can this unlocked read of pool->umem->flags race with xp_assign_dev() whe=
n a
> second socket shares the UMEM?

Yes. This patch adds two new readers, but we already have the same race
in xsk_pool_get_rx_frame_size(). E.g., virtio_net calls it from NAPI,
and a failed bind on another queue can write back the saved UMEM flags
even when SG is off.

We can fix all the races in a separate patch.

[...]

> [Severity: Medium]
> Does chasing pool->umem and umem->pgs[] in xp_check_rx_frag() regress
> cache and dTLB locality on the fill-ring refill hot path?

With !CONFIG_HIGHMEM, the extra fill check compiles out for aligned
chunks. For unaligned chunks, we only touch umem->pgs[] on refill for
multi-buffer ZC when the buffer spans two pages after skipping headroom.

That lookup can cost cache misses. I'd keep the fix small for net and
leave precomputing CPU contiguity for net-next if the numbers warrant
it.


Thanks!
Bj=C3=B6rn
