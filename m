Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939443;
	b=Xc/vw5dESi90EwhnVIbnQ/K6Jn8BF6cO9yYxoyM6Q0tso0y/zIKT4oClF1MpF1isDs6n
	 GED9G+E+WEd0kPJHYG/l9iROBtdWjzySTETYFrIKXs8EjukBfUTYjxJ2/txpsqi5lvCZC
	 fMazk+t8JjkU0trjhi18yzUdysLrdqnl5H1OaguEAXcjgCMUifVfNSyCe1+p0aMOPaLgo
	 7YmrxeN/oT5giQiCo2RLoN0hJUY0+DWPM7PXkapcQLD9yvpXJ5IoWXP0j9zaYBAx/FBLb
	 qEtWBIZ/XkRzMbGjHa++hrtiI9UoIQxBq6dV3X/r9sUu28TazE8mae+FngsArMDazkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939443;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2p3yGaGyNoC9BYW6u8qt+PhpbRdT80xnUF6VZSY6HZw=;
	b=3F7LxM3tl/ZutEBQh1KRgfmov+yjBLjRbVYQgTW/xDpwmxx5C0CgGOa66f82u6Z+tqgm
	 aWjNLg9k6PEiAvwxHTEx17mWTBx8a5kSSNlB0YTZwOL4Uyp8r5TkVTWC5E51C4+fa0IvU
	 FXb4oCguJhvWu2NqLJunKnnO7fCPyZn+XcfeA6pYJHzgPRLYxdKb1PUe9PGuG7giaXwET
	 M78YQLufyD6oJPt9cT7qJE5PZH9knz/+VEzHSdyQqW+HRiVmjJscnAYhdkIGovFEW1AFF
	 IymH9nTW7nWZc9MyL3ZeYoFUmQu5ZO1N8PTYWB8mPo48il7X/vJZ+CR8W2/bg/i+VtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=RgveosvL;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EDF606A325;
	Sun, 29 Nov 2026 08:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EDF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=RgveosvL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1795939437; x=1796198637;
	bh=2p3yGaGyNoC9BYW6u8qt+PhpbRdT80xnUF6VZSY6HZw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=RgveosvLvnzrXSvSAZ2ncKg2DltMeEaqikkMSjBDTM2mn2hln7/8+558wqLZ1w7Se
	 wf6ggN9new56cJ/qUlrArY/ctI9elzScbBsO65JgH7Nb/hutgAHa45Idcd8o2MVjF4
	 RykykF8hCty4Sum+YtJsFi1seA+vrpNCgFDe3UYwijl42ezRqEdIhUG8Ddd6WY+hV8
	 15QgDVm8d/PDONKr3HnCO3PCtADg9v3AXYKPO55O/yf/OlaLzCsbqCUET0emGOSiEt
	 tyHxcHQhNznrx0udCtNgYBcRbiCL9YQZqtHAn6pVNs2JmxjgxyMPflOtsZPMeRkj2/
	 EgtNaMgzv22FA==
Date: Sun, 29 Nov 2026 08:03:50 +0000
To: netdev-bot+sinfo@kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: fix XDP ring leaks on setup failures
Message-ID: <ImokWxi-fpVfkOgEpFXL98HW_WOhvwYkhzNlE_4JIvmN_COSZGfZD8GHAQc4awqVtUsQ3qx_jenS8JBQCjhEhln6P7MmrDkl2B0qrKNTCgc=@jaeyeong.cc>
In-Reply-To: <179593223468.3305.16477800614102184859@kernel.org>
References: <20261129055937.273668-1-lee@jaeyeong.cc> <179593223468.3305.16477800614102184859@kernel.org>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 0833c64524d91b0c6c5c3f655d17d5fcb9109ccd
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

Hi,

This issue was found by a static analysis tool, and the patch was tested
under QEMU.

Thanks,
Jaeyeong

