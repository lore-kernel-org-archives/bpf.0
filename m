Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356350;
	b=k61kK+3lari8+MDrXQZYpNi4h235yfdSOdLNS4BOkbtpOWGnTeoYO0hBkBKXjVC+NVZV
	 owUROvJzxND+BPJGpxlgHnRfbyAaBceMcLBX7OUf88OaQFjJjDTIIJhT7tQy/cotTVqlx
	 Nn/PPoFR3yQw+pzFROYOlRDFRENQOKXcuKapW5d0fu7GHtaLjt6nv7EZMViHW+1O6can+
	 yKXA2ITMPUNZrx0mxdsxA7iO1+bAGBSPcoNglLAz7ftMqKzwCGDPzVCwIyaYQSsWPZC1o
	 LZgbF32HvenZU5H6bJgTjouOb9/ESy47lvnBK9ghY9XbhLAfdKVUBtk8HDfIZgz4beQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
	b=vLKxepEKPAKeIdB6cIbTJeBhpolQYiHDiphb/1d/liTyRjyidbDjws9Ikl41jVOu6r7s
	 Ge7wTMupXBf1Ja4jPTHSQFYRhdgD3TMT0b6lCxOu94z0lF92Cll2VvObI5ZJe27jsJfhE
	 yRG9ermShgOTSTKOWr71MmAyW7CtcBfOBVrzUkJgwLfrSdrRqLUy0kLoU4zoa1YXPzyiE
	 vIF/A0HK/eKSmXv0uDDQqrR+hO4QuKM1wy01HVgAAH9boyg3Tzjp/KukNgtfKtvBJGVR1
	 cj/p78OOdfUEv8vTcc+3y2D5q4+8OKhMffmt2oJjDm9W+VjY7XHh8FZkZLvpcsVGi9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjNhm1XM;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F2A606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 03:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F2A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjNhm1XM
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so253439b3a.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 19:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356349; x=1796961149; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=GjNhm1XMvHyzf6kyaWry3V5mVeHn9tzhTM6aRZFL4z+viCs489EbXK2pg1k1DuO2mA
         61DmQviDd1J/hp99JbJ9F/xD/kP0xPGSntp2UME9D2KMWbyhkbEKtqSap+v4wlUB/jZw
         KC4IuU+sTmlf4Wx9sX9eyy/pAWWi3/3UcyWR4cG8awK9Rn0SKn6WyQLvrSH/q0jTMCi1
         k8a9s5QZ5VqRys8M5XZ5Yqesdc3krlST26PZ5M0vuey/63404LYi8XlubM0PCSlWAMHL
         WHE34lFkmeFU9PhephJjB0/9mXulN8z1WF6MwZj/CGWVFy4mVUQqQiAlgsi5i0u0x8EW
         +OqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356349; x=1796961149;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=kA39zS0+1coW9Atx7QaNvTX80ih9VIgA8ydsda867X0mUMa1WKFwkaP9Vntlam5183
         OI387IK79f8otnUjPc0VNNa/WLGiBTJaC0lnuSV4EgpOZrIl9a77uP/jrvZQjiF4J3qp
         QfQk4h8m7Qg8WmHY1QaHR0OAyEZ5Hbh+kqifJN/88iewYq3PcLVOX4XitHZo8ppT2ijJ
         5ycEIVwohWJQGEfMvP2L4tp2eUtezP6sqSO8kvxdAcczDxO/JAzk+Jvf4T/nBs74X9Vd
         XfWs+HRhDNjHMQEGdg1P2v5+N9J1n9izTjJ8b4ThZLHZscTO7ROQnSHDboNCm9c/QAYm
         GBIQ==
X-Forwarded-Encrypted: i=1; AL+hErF2jgDW8uIiat/MDVRY9u6pKC541eTlqptnkGU6Ho93Fl2ZQNjSb6M7OOCkm4gOpwmwHQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SLTyhwPr2fDlIa76zaHWQMUlE1lIeafxvwh6vwf0xdA7bnqn3
	GvEXHOHF2oxp5d0tceu6RgNDPF93dFWJlFTtpEqNIz9U8wcKb0oW0mCS
X-Gm-Gg: AZFdTZfgP2gNndqwOR60ENE5L3wJlNgPttK9bJoKQ2mm5pPiADnOPtI02ImXDVrpuSv
	6/kgVvYLUPPKLrYa+QmeAvjMQSxZbQoD3AV9YmxVMWSM/YqxBY/DAEHgWdogqC/xmMtn2oHwUMR
	xN4S063xvzBnJFnH83DkJbqQWoCnE7eClqSuxQC/LCnlsZ5uv+8p5Y2DN0IgKbeHtZfPeruXGPZ
	hjUG8gqAcUvvhMgwBwX79MVUhCXCqIGUamoRf9/2alavMOW8DHt2uAhZI7NSUUKa08zLx8YYZ6w
	wX7RuXsVBOduVXvhlR4kchoNbYB/d4XNU82FC1v3GKDWcWM6dSsF+/GHg7Sv3GMR2pDYzwwBEqd
	h3XHpicg2MSX2xvWjTyigtOd7yFxe1tEJTYL5kXaP7uKSIq2WP716vntD6/DiarTuNGl9EeF2uq
	lJDTTjU5z+OjsA+jjUXN+/nsj7xqJNltznErih+dcoZ+ziUj6F/YgysUMdnuUsXO8/5kcODgz0C
	jPpofE7qPj/QTBMxlVG7FU9F8mGjcvGd4zXGcOAABKy+PYZ5e+OEEaI/6T6I3+7E2lZ2myc/m/a
	travTDhRXHVD2T7ZtxceJREZEFNELKA9fC+n9kA8ahoHsCPyf1ntvtX/cJIafubPPZmeBRQyavt
	eprFKiZ6TBjcPlZ3B+5aZ67TP7M6gVyD6s08=
X-Received: by 2002:a17:90b:1650:b0:3ac:c98e:345e with SMTP id 98e67ed59e1d1-3b5e064624amr476629a91.45.1796356349592;
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm1653687a91.1.2026.12.03.19.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:52:28 +0000
Message-Id: <DNBN6HYLSK0C.2Y915DYJ40L34@gmail.com>
Cc: "Alexei Starovoitov" <ast@kernel.org>, "Konstantin Ryabitsev"
 <konstantin@linuxfoundation.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Vishal Verma" <vishal.l.verma@intel.com>, "Dave Jiang"
 <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>,
 "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Tejun
 Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Changwoo Min"
 <changwoo@igalia.com>, "Josh Don" <joshdon@google.com>, "Vineeth Pillai"
 <vineethrp@google.com>, "Peilin Ye" <yepeilin@google.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Lee Trager" <ltrager@nvidia.com>, "Balbir Singh"
 <balbirs@nvidia.com>, "Shameer Kolothum" <skolothumtho@nvidia.com>,
 "Himadri Chhaya-Shailesh" <himadrics@protonmail.com>, "NchangRoy"
 <royfru44@gmail.com>, <bpf@vger.kernel.org>, <sched-ext@lists.linux.dev>,
 <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrea Righi" <arighi@nvidia.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
 <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com> <axESaU7dczuVf6Jt@gpd4>
In-Reply-To: <axESaU7dczuVf6Jt@gpd4>

On Thu Dec 3, 2026 at 6:55 AM UTC, Andrea Righi wrote:
> Hi Alexei,
>
> On Thu, Dec 03, 2026 at 04:25:33AM +0000, Alexei Starovoitov wrote:
> ...
>> Only half of the patches reached bpf list.
>> In this shape is unreviewable.
>
> I'm hitting this issue quite often recently with kernel.org addresses
> that forward to Gmail. I checked the bounces and Gmail rejected your
> copies of the cover letter, 2/5 and 5/5 after forwarding through
> ast@kernel.org, reporting an SPF failure for kernel.org.
>
> But it looks like all five patches and the cover letter reached the BPF
> list:
> https://lore.kernel.org/bpf/20261202182648.2239421-1-arighi@nvidia.com

Sigh. gmail oh well.
Pls resend.

