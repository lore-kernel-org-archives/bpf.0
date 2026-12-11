Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979888;
	b=kOCU/ZD5GYyIDQ0iY/HysPW1AJhEjyOL7q6om7zp+fVfn3PQ4ROtEGDqJtQ0eeJVrLMQ
	 SdHVDbSyX5i+Lb4L10YlxM7Hr9nlp7axRZYonF1oA5VCjUz/nkDQUXVb8ESuUUdLSDHRU
	 ZPOWRDFbtLKWBGsCnWEi/2aYOodTIn4Lkji+EIffwarCwOC4+LPiEseGSNdFOXz2TWZx9
	 B9Rwp+R1YEKyybWlcjX1KqFZ0R6oS6U4jNOVuF68sywR5nb4upiVL7da1BChIn7jBoXJw
	 ItqpvNpgQq5U7WGGESfCPWlnHQJwQeW+KqT21I3T7wW6fXA12zV8RHDQ+LuOUQlTofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
	b=0bX97wsurUBIIiNxUBn/WdWmmWM5KgETolWN1V15t9LZY1BqvSB7mqkkRO07qP8UB+UH
	 yFbqnf6Mqu6d9HFZwAAIeZEptvbxF7hj7LqdRcq7Vc1Ph/uVt1XvwnSLS2ZcDi3dOIIFJ
	 GsqU7rcWyMWL08mwbXYat5eevwWdRiTlabREkd/odNnWBdYxS4AHeibsdsEZMI3GpP27h
	 423FLbZ0Q1foJ07zj8nCWAQfF7dfDwbRz2r2dVOx6K3xjBpU5aR/9JU9JZ6lKjtcE/l1R
	 QrQXr4FZ3ZwJPudNgPnT8o+OTiIxecFypZunMCVkgEcWtcElqGjuz2oOIBdGfs5vYCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8121B606A68B
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8121B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so6153655e9.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 01:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979887; x=1797584687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=FJuKYGqFONjdoGawpofWUS2Nh0+u9KY11ntTD2nkISujL6RIseDlJdlKid5a1hB82x
         47OT8KnTGfNbir4zGzWSW1MGeUHzmWOOoEylA6j5rA/hZCv6jAz/c6o4O2/Wke54g1UX
         HTlBCpwcEyFabPoRjt9VFCh3LJqh7H7mXIiA3SZi87sxXqcIMaQthvsFio82Cwr7ZJDL
         CeSSff2gfpCSc/AcHw+r48Efakj5fozWylAXblpOEA+JcRWQg0rNkjOCsJPYk5gum3cZ
         bpVZfYDULuADOjYPE4GIs5znvUj+Cb0u7rB0HNUWf2lqrHutVlDz4M2qC2krzbX9VPJR
         aYeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979887; x=1797584687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=qDaovMEDf5nQ0H6HUjImWL+fTVo4egNNZMReMSHfodyx27hLfJ5NEyNl6OrZuWgAs7
         Jf2Bfn3Xx4T/FZIudWFj6idraoVf/2M0WxqHBMG5vgbgX/KOaJ9byQQGCa5S9bd+Gtxv
         IAHz4OGuwyS/9wVVkUIy8fYG6ewkw8QWXAYZ41jfW+are6Gm8SRu9+J+d9+0f8p31NgZ
         FHDOdXk8L3PEa4mcxPCCT0xUTZEp9HpdVl2fKRIhF4KWcGmpo3yeoevT+E1IY+TT6cby
         JGtK//6POspYkMWItUn/L+aV273PFNA35wNFhXIlEyReWGLl/ThEN5CDhMxqJ3341AmL
         VCDg==
X-Forwarded-Encrypted: i=1; AL+hErHLSoa31flrEU29DKsOn3yGbrvpUcioJX1df1Wk1QEMmEXvc74b0C7KkhSpj7tHVc+v7Ck=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sX/XMJXddZgThDKeqIpyqlYlGJK7OicXS5itQHwVXWiwhc4OH
	lGWzSMixk/wNmAyrABF4adDd/ySoxeBc+vu6OOqprQxpg3+4hKBROekw
X-Gm-Gg: AZFdTZfWGdL5RJ4JeAiiLJAMo8NFu8/cTZRLU4s0skCbI2DdsQCntHXvcEqlnQ59OF0
	4l7PhNz7KMCIbZs/wZd9CF8uajuVScD+G3S9xmM2jpsh/H82rj5viABANLxDGlfBxI7zw5QkZCb
	TL5gIIZH306S6dLRfBuYoBmD0kodvvmvhx+/qFynGSXrp1Ztn5HPyZUQWGRfQKiBwFpMSXIRiHH
	AmGxJSku1OhMKHNZxCkB+d7S5JsFgYHYRHiNFMjAfIFRDz+YEsyezfUkVUZks8eDCOfr++TjSQI
	mI4FYGop+/EGjU8weXVnzt+8Ztziaa+3jqiAJc+N2d/ABiNO+uHFxKZlxnzxlF8xFjDDmfDX0cZ
	Pdf5RkbzDOGqYVdxW2JPy/pmTr+ZqQGGS3d3nPcqxPT8st4aEqkiGoSy1aebp9jQ5BfUfZWr5HQ
	VhFWVpATidC8rKLYXB+pxrMQVCVvKwnZk/nBnK+WyrLXDx9IQHIiCOz97nKRbzTZMQMORfpbaII
	4FxSwyM73ql+VAqRtTUM2r1SxuDcRYHH3DPpHl7M0H5oL8TR5BdhXEQ3Tn9bLuXOvq6bgvqtrl2
	cst8UM4IbWphyaFf37qtL12iRWEKAMppNePwzDCnfv0OIQt31ZawFzBc
X-Received: by 2002:a05:600d:2397:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc27a12dbbmr23853975e9.15.1796979886727;
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm26129675e9.11.2026.12.11.01.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Fri, 11 Dec 2026 10:04:39 +0100
Message-ID: <20261211090439.591118-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 09:03 PM, Alexei Starovoitov wrote:
> Agree. We're not going to expose kern_sys_bpf() to the host.
>
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Thank you both and thanks for the pointer to Andrea's series. I will
take a better look into it.

I should have been clearer in the cover letter: copying events is not
the main reason for preferring a kernel-side solution, it was avoiding
the userspace modification altogether. Joel, you raised the same problem
for Android guests [1]; is it still one you would like solved?

Two questions, so there are no misunderstandings:

1. Is the objection to kern_sys_bpf() being reachable from the host,
   or to the host loading BPF programs into the guest kernel at all?
   If the former, would a narrower interface acting as an intermediary
   between kern_sys_bpf() and the host be worth discussing?

2. Or would something without BPF be more acceptable: the host
   enabling tracepoints or kprobes in the guest, ftrace-style and
   reading the trace buffers over vsock, as virtio-trace did [2], but
   without a guest agent?

Stefan: the confidential guest and lockdown check makes sense whichever
way this goes, thanks.

In any case thank you again for your feedback.

[1] https://lore.kernel.org/all/6595bee6.e90a0220.57b35.76e9@mx.google.com/
[2] https://lore.kernel.org/all/20120724023657.6600.52706.stgit@ltc189.sdl.hitachi.co.jp/
