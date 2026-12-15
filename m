Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353550;
	b=OuONMlNuUbvYMJx6ep0AqlPLy+jG1eTXi1uuZvdz9J3UsDpPZcO/UnasFeavyXI1DAuF
	 w7VEe/0habY2efOoG9p+ihQtMCfV925WhcrupvPGkivJ1KA8Axi+BNDTH6R+J0yJKKe1H
	 fRt1dMZytuA1w5rpFJY7RCqkrD8J6FVc9joEr5kB6K/oTMRe83Qoflae3y9gz+qLAhrzo
	 n/tmHAxq189eB72ltmloy96358Z8ONSlAawxKOpl58E10SyVQS7JXgFYoKRgnmj8qrvCh
	 Nt5D/YnEaKD44c/wwRPEfhPOgNZj+uo/rPRF+j5AnMgSjGoULK+NBRgR/W8MVjgU3Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zANxctTh6Tzl4lluyvxvBAW539SSqg1Netm+RIOfeXM=;
	b=IX25IkUc/diXJrMBw7iGtZT0cb09jyir6PKvLUI4VpXWkIJpDlV7T85ES6hfwq/WKzL6
	 UFT6EzbEStabEs81qe6ADs3L91xko7AsomQKIwRzPiqBpmdIQ383t06Hn8yx/r+oK1cyB
	 Mxx1iQh9K2RAuesDahXk0aIEgmZL31RC20Pdc/XYqCweFQJNETF0wUUc4Th65yRdy9a7t
	 a4MTnXW1UR2GUjsE29DjjFv3ev5p21Q6D/w6SKid4rzKFW0FZO9r2oFCi/8vIA9Qxr9Z0
	 uZrUWGuCURs7HLWiT80kBt0U61GoD+iesxcOIRniKIh8omxIyhxtmTHwJJewthmjPMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaaap1sc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08F6606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaaap1sc
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bc0a1df570so2536785e9.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797353548; cv=none;
        d=google.com; s=arc-20260327;
        b=ibFU6Ua8qapmPzWILRR20HNcetKxhag1DPOSJWCfn3FGUXwesqIHiavQjX4tlmYCBL
         GAHc83dsqGYmVGVfmV9JphKai+JkOaCnB+yC2M889rpNGXyhPU+iHb3+LVF1qKL8i4tp
         ikkkuy1KnjOIZXT0NVMg0AcPn/BhN6JTZvJfujYs1jyyAB68egqG+pzZwpgPgV9JyB9R
         /nFRciUla1BDBs2I5fUrKX7XqI8U8XTNwHhiuJhqL5htZkWU/P8SCrLbT+5t60wzJt5q
         fZ4XVTJcZHdBfgaqgrABK9rx6+pria3p6QSlBxTrcI7EHxbwnsCJsDrvMlFg017MFM+H
         02QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zANxctTh6Tzl4lluyvxvBAW539SSqg1Netm+RIOfeXM=;
        fh=4C+MepG3zWQRbfFZRK9SmK57zuDMXJDAwiYGtG42mX4=;
        b=lwWbrijz4ln/KwMMUqbsaEpLa2wDgv11GKni68M2Sx26noOZ8adC79iVSy6l40iKxY
         QUCuQYStjARpLNacw4HrHSLO75C4+PUxXlIZwnMsg2v4xPjWIsFOdZfadkXUwko1KF5s
         AcZuNe2Cjh9o29iu3DpNvJz+MQny7aGPxIRqeOljoCCXAyTRD0IMb+eNMRbW2QKb65/K
         j0ZdCKsL82MhambtN0mqdaM6QNlyKxXOV2p3laxGnjCXrOUSIvhKuOSEMGof4lzpbMVO
         M5cNDVKGW0PekhVLHrBdtu3YhCjwLSog+zHFj9Hny9GFOIY597nojd9RWy2GgqHOMA0U
         76sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353548; x=1797958348; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zANxctTh6Tzl4lluyvxvBAW539SSqg1Netm+RIOfeXM=;
        b=yaaap1scTCtJgwggNEiVagyJ5Y1aIdNqqCCxh1tucd33Ons5EWY53H2y8x/5mmdzRC
         1htAsq1m+19IB2dwshhqr8NRUV27Yd9XGAYbc9hB3Hx8dfABe8xl+OsKNUt6zgf/WZcf
         PqaUhhxa7hGdaZKh0OuqFITwCi6Yb+RNXj5EfI+owef0H8syjuj1QqEmeFcamrdQI9wX
         VtJKShYi0xbFljiYxlS+P2NakegZt7ZFOGtQAMlWdPxm/R8L9QCgnP7NoKb2AJHv/7Z+
         KHZZo3Kqgey/O3BNI3RoX/ePmS7dKvy+gZAuyuISdHMhOOxbKtjaxTj9zaYRZqlz7QEW
         iATg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353548; x=1797958348;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zANxctTh6Tzl4lluyvxvBAW539SSqg1Netm+RIOfeXM=;
        b=eyebeL5IZjaY6Oo3LNdGtt2RTKjqlRj/IFZHzuvapk4oCM1ryJhHRu5FGKZB9yw3Zz
         ijeXPEN9MuZbG49vCGXca6qx5KKvDn1LWXEW83KaWMRy4AAbqPxU436DDHZAm1sJ2FzO
         4dVz3C4eLdT+rrNqxZ2XgJC91FznaWM58OPNcBZeU7eQx3pmgU6p0ruzj/F/FwWPuvpb
         fAjNDwU8F3XjuUsi1ByKTsyL4t2IABqVAYWjl/K6QyqDVvwi5q0p4kHc+sM1prZI7mDH
         G6PtRscKxHJq73FG03Gw1O2/E9tbHOXM+8iSXGPWBaYVYDtCjtNkToBlPfqldyJTBU3V
         6pGg==
X-Forwarded-Encrypted: i=1; AL+hErE70Dbb3Ih+D0ntbGR/7l7OkwUVl1f9gw1FQySqeAqw5B4a/TMiix3j42y7MvbzVQCr6Mw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtRuZ2g+VjtsyatgAr/yhauXHUnOCCM/pVGxqkLjIjDG73XRUK
	yel/nwZHtCKYgzTcXwmucgwhM96/Aqx1/lrAqWo+n0J32vDN/CsbHa3lNOSDYBUAdCib9fYNjkX
	BvVvtSE6NOEBpq6t/x7/B95I69CEBeBQ=
X-Gm-Gg: AZFdTZctREVBr/clLVYg8o7ezlaU42ajrOOaFdDDPIx1Plq6Hk8UpfDkv10fS/jN1wD
	YZsxlUEqqRT7DHMEFQYFslvLYcxLlD2+Kh6Snqi/0rf5Hh/yaIQTxtQMEQX9DZ1zYrN4gJgooje
	Wo/kiuYuUzmsSucf4u8MGDx9QLXT19tDsAwwS3kG27epcS1JKMKMgH/80BNd46Xyd7gx9PqIoz+
	XKjQAjFD9lYvnZhodQAWcqhNrj3wsxBsQphptCS4TadvaZuop7sJS6ziRXqOPgSKVbO1HbAv07O
	bovY3aYvWG7qMOlM69v9NJ7k9lR8DP+3OlOoXcQ0C38v9gVz0ICnhPepiNDHkfXqrCvepW3momx
	6G3X6A2qIpufvOyWBmhjLOaRsyH9q5zZsVImQ4k+TAAHPvB5qSDA9eOViHVTZaaQfLF2EddfPEa
	7HB1wXPcIoKl5QYbVfAF1Xb6UR33RuDBJC1P65hNXVEYZIQHnJsmUQw2CusLQ5n9grJV5ccLOtv
	QY=
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bc368a5b6emr184024195e9.16.1797353547799; Tue, 15 Dec 2026
 08:52:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215112147.1966114-1-luis.gerhorst@fau.de> <20261215112147.1966114-2-luis.gerhorst@fau.de>
In-Reply-To: <20261215112147.1966114-2-luis.gerhorst@fau.de>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Tue, 15 Dec 2026 17:51:50 +0100
X-Gm-Features: Aa3M54qdFE90OQ5QS-P5NDNjITZtkIeTrURlVbSi1H4R0IIcWSXmRAHDyvTRQ58
Message-ID: <CAP01T75yGuBZ_N0=6SA7aFQNqFE1EnoQLwRYhUkBBhRfngF11A@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf: Reject a pointer as the offset register of BPF_LD_IND
To: Luis Gerhorst <luis.gerhorst@fau.de>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"David S . Miller" <davem@davemloft.net>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:25, Luis Gerhorst <luis.gerhorst@fau.de> wrote:
>
> Leaking kernel addresses to programs without CAP_PERFMON is generally
> disallowed. For example, the verifier rejects a store of a pointer
> into a map, the context or the packet, a partial copy of a pointer,
> and a pointer as the offset argument of bpf_skb_load_bytes().
> However, check_ld_abs() only requires that the source register of
> BPF_LD | BPF_IND is readable, so the following passes:
>
>   0: (bf) r6 = r1
>   1: (48) r0 = *(u16 *)skb[r10 + 4096]
>   2: (b7) r0 = 65535
>   3: (95) exit
>
> bpf_gen_ld_abs() passes (int)(src + imm) to
> bpf_skb_load_helper_16_no_cache() and returns 0 from the current
> function if the load fails. A socket filter that returns 0 drops the
> packet. A user with CAP_BPF, or an unprivileged user if
> kernel.unprivileged_bpf_disabled is 0, can attach such a filter to
> its own socket and send packets to it. The packets that arrive show
> for which imm the low 32 bits of src + imm are a valid offset for the
> load. This leaks the low 32 bits of the address of the kernel stack,
> of a map value or of the skb. In a KVM guest, a linear search over
> imm needed between 108 and 11055 program loads and packets and less
> than 2 seconds to recover each of them.
>
> Prevent this by checking the source register for pointer types, as
> the other checks do.
>
> Fixes: 1be7f75d1668 ("bpf: enable non-root eBPF programs")
> Assisted-by: Claude:claude-mythos-5-2
> Signed-off-by: Luis Gerhorst <luis.gerhorst@fau.de>
> ---

Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
