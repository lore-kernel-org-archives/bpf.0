Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140871;
	b=E7/cZzjVFmzcxIEDZrEq+dGSod79K26OtBIrmhC0wat4s18INMM15UWgmPBioXHnEDkV
	 mcbGcKFlTinQa5uw8/QG71B8ZzQywTANhdhAKW7MmLQmZ+lfL/qTyk0tF6/yol4aCRKMa
	 qv//U/P0T79cdLsgoxB3XTOkE0X3vm62w+8Aik3BlOkjADCvQYr5zahKMeQ14BC1T1oFM
	 en9LGKEfGJ4FJAovO4HURH0PIU848ZIBrSHsmE03/7k4IWyeYbXzO5KQlnbpJTTRZtHjS
	 kFnrHLWepXdk104a0aRdxPaN+KmtYLQN9bt/Pll7/Wvdkb54m60lg+baelgZd+K/4Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=h0s7CYnO1nNOZMWWDMxYC9vyT/oa44FjfhQ+dvMLHbQ=;
	b=goqF8bELbWGwbEVrm2aVCSP/MfvHAO/m0I9Z5AHzfcwZlbrNRElNLGfyojbe1vNjrnKp
	 QQARepAFy2/zy3nvuR/LE0ZFpiQ0tDrSbNkUBJGxfTR198iESNVFrrJqekXOIa21OWB3j
	 gSRmvXb4X29mXw1SlrAMKLrlRg2Mr5XbsACmo5y5haaU69XDgrF80ZM/KSsPuX4zPRMNo
	 CO7orS/s+dcEw9GuCKOPC85oVyOPJ8/miEHnxJXvQwU8vsh8ua9o5RrGusEHX0HWL1HFt
	 xkUG1iebqhZuzd8WkGHTd0eL8qmfLMabRZhUgLQ4TisoQVuhiIj47q1pb9s3pidNiXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfwWpieF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E73606A31A;
	Tue,  1 Dec 2026 16:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfwWpieF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B88AB1F00897;
	Tue,  1 Dec 2026 16:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796140871;
	bh=h0s7CYnO1nNOZMWWDMxYC9vyT/oa44FjfhQ+dvMLHbQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=BfwWpieF0f8w8SLb8iRpz5meqXEXimzmlh1fcSKTh/xSKpUwbnIhsj0JiPOxOB6rd
	 Do4GtRuEkrwUiP6Tabrm3HuUAKOOYStKl2Hz8I51XBmqsa6dMyeRIeuEdZWuYtKaEV
	 EnW+iYm/DFxJEHT3bQPMd82FLCwXDYHN8ktW6/6FOI8Z51yEs2J797IP37NAWlP5ms
	 MQUoO4DhhQuGPZLBiWlZh1NYOzAgHG1ZTFl9H8/3ynWdTrg22Ol5kcmci4reiaarq4
	 hYDovvsvwNm2ZPvbWLSIo84+k1oLtw22cwjh44NMExSXBsOSwH8pZneLm1pxwDi+Tp
	 DdVdDHDiIDQ7g==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com
Subject: Re: [PATCH net v2 4/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <179612875904.3146.8079683295083998736@kernel.org>
References: <20261130123737.125432-5-bjorn@kernel.org>
 <179612875904.3146.8079683295083998736@kernel.org>
Date: Tue, 01 Dec 2026 17:01:08 +0100
Message-ID: <87y0a9ng6z.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

netdev-bot+sashiko@kernel.org writes:

> [Severity: Low]
> The message names only the libeth prerequisite. Does this patch also
> depend on two other commits from the same series?

Yes. A backport of this patch needs patches 1 to 3 of this series, which
stop libeth and the skb builders from relying on the shared info at the
end of the frame.

> [Severity: Medium]
> With XDP_FLAGS_SINFO_EXT set, bpf_xdp_adjust_tail() can now grow
> data_end up to data_hard_start + frame_sz. xsk_rcv_check() in
> net/xdp/xsk.c was not updated. Does it still agree with this new bound?

The larger tail only lets a packet that still fits in its own chunk
reach xsk_rcv_check(), which drops it and counts rx_dropped, as for any
packet longer than the socket's frame size. Nothing reads or writes
outside the chunk, and bpf_xdp_adjust_head() could already reach the
same check. Changing the frame size limit would change what userspace
sees, so I'd rather not do that in a net fix.

> [Severity: Critical]
> This is a pre-existing issue and was not introduced by this patch, but
> it is in the class of bug this patch closes. dpaa2 stores a kernel
> pointer inside the UMEM chunk, which userspace can write.

Agreed, that is real and separate from this series. I'll report it to
the dpaa2 maintainer.
