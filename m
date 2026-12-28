Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448323;
	b=vOX8foFyhAIKD/JygsSp6JQaoiqMiJhLrjguX7RrAv/BgkgzCDycjChmOcqFP6zhsCeN
	 8G6jjJ5Nzq489JgDkNMcrzu3ClrONTBFvi6qwhY9LJhFioSR70O1AGdDNN5U3J1h5xavK
	 Vy6nzYGnJIZ3iG2I9n9BxmtzD2RVn0EnGHn/EQQVqwHOrEnrG3P4GB7bFYxlisI1TOVXe
	 RgzBgrryss0reXq+WMtzm1MrrZfdUBoo0XZMqyxOyqTcRCpVphxcbtpMDLHgjOiVHXijN
	 SaTlWBmWnozMYbuix+HsVyC+bRuaL3P9qWcAXgOFymKE1aWPXjBDfPgEm9AOjV9vR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448323;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Xw9+p8C9dK7WBE3dJW4CeJ+u9qbrnWedLxdqoK479C8=;
	b=Z4HHJv1pjjgtJfZFQ6XuDxh+j3zkfhhgoFQ+78W/ybjh4cI0y8xjXESuzbrMH0gQFK+g
	 BRVTqflC3R0YsHm0ahru14nXYZKAcuUwhdQIoK5amQH1i2XZMN2h5F5YWA4li+utt/Kuy
	 sbeqVNkOfwR/DXmoQOmRA9bUwR92q/ydjCAkgxg7kVLyb25mjHF1h09EAg+E7AcJSrTft
	 lzurVeXjlJ2qVym4w85c8gNEShEbwhisiBiYXheeYS4z0A1qf3rljFjh7BlTKT9Iavtcg
	 puBWC6Txgtg4dlR4FYPgk+Yg/M0Odgp+zC15QKoZg7cHhUwYOZ6L5oT3cJ4WRS7lpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmiIREYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F12606A31F;
	Mon, 28 Dec 2026 08:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmiIREYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F151F000DA;
	Mon, 28 Dec 2026 08:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448322;
	bh=Xw9+p8C9dK7WBE3dJW4CeJ+u9qbrnWedLxdqoK479C8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GmiIREYvyNf6Rbp556Juh6KxewDJAjfkvymzoAxsnej/ja7OQju6L5dBvNZwTSyiT
	 6paY7WJoJJDJ2AD/MEm7fsxlHa9shs6P0B56LSza5y8dE1a4BEu/2HWaNCwPpLv8IC
	 OJGmpcHioFUfGTAYyEvowRNLS1Jfe8vQwZiERfMVd/3vn+ceprQfsBhrsMIxfC7FzW
	 7ONN5ZNSbYuKJp5afNswjHExH+iA4hMOYSN9VuMXVc7SRVPpPm6PFmeUPNPoSH49p4
	 mx7yomI6Bc9LhnRyHVYYk+S89x90ZmM0VdXBmg4UOcRe3p3uM7Vo/XtSvxF7xJJlSx
	 9nqqMD8MMQtLg==
Content-Type: multipart/mixed; boundary="===============2232861194912662490=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <8eef17c2711180170311c955845a08601f2d622976f61cf181cdb4726fed46c9@mail.kernel.org>
In-Reply-To: <20261228080926.1415359-4-l1za0.sec@gmail.com>
References: <20261228080926.1415359-4-l1za0.sec@gmail.com>
Subject: Re: [PATCH v2 3/3] xdp: do not release the ZC buffer when a frame redirect fails
From: bot+bpf-ci@kernel.org
To: l1za0.sec@gmail.com,joshwash@google.com,hramamurthy@google.com,andrew+netdev@lunn.ch,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,ast@kernel.org,daniel@iogearbox.net,hawk@kernel.org,john.fastabend@gmail.com,sdf@fomichev.me,martin.lau@linux.dev,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev
Cc: jordanrhee@google.com,nktgrg@google.com,maolson@google.com,eddiephillips@google.com,kees@kernel.org,jeroendb@google.com,pkaligineedi@google.com,willemb@google.com,liuhangbin@gmail.com,toke@redhat.com,horms@kernel.org,netdev@vger.kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,l1za0.sec@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 28 Dec 2026 08:58:38 +0000 (UTC)

--===============2232861194912662490==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> xdp: do not release the ZC buffer when a frame redirect fails

TL;DR: Commit message only: the claim that the caller keeps its buffer on
error "as for XSKMAP redirects" looks inaccurate, since xsk_rcv_zc() frees the
buffer on some errors. The code change itself looks correct.

>     xdp: do not release the ZC buffer when a frame redirect fails
>
>     When a zero-copy buffer is redirected to a devmap, a cpumap or a
>     map-less target, xdp_do_redirect() converts it with
>     xdp_convert_buff_to_frame(). For MEM_TYPE_XSK_BUFF_POOL this calls
>     xdp_convert_zc_to_xdp_frame(), which copies the packet into a new
>     PAGE_ORDER0 frame and releases the original XSK buffer before
>     __xdp_do_redirect_frame() runs. If the redirect then fails, for example
>     with -EOPNOTSUPP, -ENETDOWN, -EMSGSIZE, -EINVAL or -ENOMEM, nothing
>     frees the copied page and the driver releases the XSK buffer a second
>     time. The copy leaks for every zero-copy driver; a driver that releases
>     the buffer later can also return a buffer that has been reallocated in
>     the meantime.
>
>     Keep xdp_convert_zc_to_xdp_frame() releasing the buffer for its XDP_TX
>     users. Add __xdp_convert_zc_to_xdp_frame() with a release argument and
>     use it from xdp_do_redirect() to copy a zero-copy buffer without
>     releasing the original. Release the XSK buffer only after the copied
>     frame has been redirected successfully, and release the copy if the
>     redirect fails. This leaves the caller owning its receive buffer on
>     error, as for XSKMAP redirects. Other memory types keep using
>     xdp_convert_buff_to_frame() and their existing cleanup.
>
>     Fixes: e624d4ed4aa8 ("xdp: Extend xdp_redirect_map with broadcast support")
>     Fixes: d53ad5d8b218 ("xdp: Move conversion to xdp_frame out of map functions")
>     Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

The changelog says this leaves the caller owning its receive buffer on
error, "as for XSKMAP redirects".  Is that comparison accurate?

The XSKMAP path is xdp_do_redirect() -> __xdp_do_redirect_xsk() ->
__xsk_map_redirect() -> xsk_rcv() -> xsk_rcv_zc().  In xsk_rcv_zc(), a
failure of __xsk_rcv_zc() (RX ring full, -ENOBUFS) or of the multi-buffer
free-slot check jumps to:

    err:
            xsk_buff_free(xdp);
            return err;

So the buffer has already been released when that error is returned.  Only
xsk_rcv_check() failures (-ENXIO, -EINVAL, -ENOSPC) leave the buffer with
the caller.  The earlier gve patch in this series (54fbfef5b35c "gve: free
XSK buffer when DQO redirect fails") notes this itself.

The code change looks correct, only the parallel with XSKMAP seems
inaccurate.  Could the changelog describe the actual ownership contract
instead of comparing it to XSKMAP redirects?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52256748174
--===============2232861194912662490==--
