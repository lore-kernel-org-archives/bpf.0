Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679570;
	b=KuXz9hYCvGlL0zaVuu9EAFUye5L3I53WmA1Gzb9KIRJ5IAFGqJ3UapTC5Wkol6ZykBPu
	 iy/uEYNO1DTGzsaV6Npwy8USUyKewR/Bq2hIcRzZm2lw4C7leSYGZeJLCJj5+i2JW1nVn
	 t6k1dwuaQyR0gAMTonbhjtnKdok38ftm4FfX8vn9TWYCoM154Ek8XWsU6QwXvAovbPLSu
	 HnqOihHyfkHFPZX45k6A8+kood9t6rARmzIbgMhdcaOQ4xUVlzaaBDRScAXBeZn9HWOmZ
	 TjiDiH64+QyMBcqq62Ip044Ml++dcEjy3CfrZerlXj1LOP2kbE8C/xUkga7zM/tgKsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
	b=FlOtGDn8XVnEgFKXZkXtjXme43yqo8Xwn4QuZPLA8qG7bH5lqj9b6Q2qAMlc+3YxisBS
	 znIuDriCFK0AznYpN0Yh4MJnl4522g3zuEIaom87lEXybIHVeQZ8IRH7KykZUA3eCRyLe
	 WjpS2raMIV0EWjzeiDpBvZT7dwxmFls4LNv183ONuVTV2n3ONvojB6REiFDk2GFLJWFni
	 YO1ttFXB3awyY/DFLZIZW7SkviOvXp/IUkWawGZNilWkZf1foP1kbmFjLl5B7z6htirCT
	 5MjND95tzMAbSmyCXVA7PRSsOJqJn66WnuCpvapintDe+k8kTqscdbzQPCb0cuVwK8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="E/scKGVl";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A652606A332
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 11:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A652606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E/scKGVl
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3754540a12.3
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 03:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679568; x=1798284368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
        b=E/scKGVlk58eZ82j8ZXtxTzjdyENKnNgaRdrCGS8kbuAbbu3bthckbv4fAZhRh+bKa
         c/aG/nCVWwvi3sX28L5RVdVt1cCK4By8Oqjtb+8wtHvpBQqWLQRUt/BQ/hSntv3bb2wD
         1FEF6koOECVB9C/iMB6FAbtaj9pW93whFYFuWE6iW//fwdsKlfRgyLEWewPsTjtmkHeV
         4DZGyISanIR+zW2maIfTjPx0uATiPfyZl2QL9km7akh3bkK4uBEfTD2FYQbufK28+aT9
         OMvw8ar44NHK1EHqQOCbA56HhaZAxD2aJHHgeGYzkFD5cOuZg3noctFuuIq2x3o0aajj
         ZesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679568; x=1798284368;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
        b=hWQIAINZLkmpyoFtGGeBQcdKPxgGVHaFOqIJxIBR9UJy/in1Lpf7+fKF3ZvzpM0hTT
         ueRw6bEgAhEDw6puaTROGtW3Px2YZ0B27aPTH3awkztknJzD4mcqkf7tZwt10aO1oy5S
         LkO6dsbBMrkCYtYV/atiqN6iUrElWy86ZnRjTFaJXx0u9a5tUxwkehcwhov7Wbr+e/HM
         WKS8zpPM6KAlyCMjwUgRUbVPCN1fKueghlHsZXtyt+dkX+wyvnUZr5vTirrdelf/w6Bm
         HbCmHUkgtrb9G7dFzrBAaqVOzuk+cvcUIO1FUVTGneUR3h7Fc7cgGIWNYaIIssYzkzOi
         IRwg==
X-Gm-Message-State: AB4q+uGxVlz0JgQ85kA/Ovsd2UGrPqE706A0ITvi4H1v7Oz8K5E3iSd2
	WEOWV/4w0orEccBHH5Z+/uwpA4uk1mLmFaNH0b5MOsA1ujfIGQqPQ7myzrTWTc55ww==
X-Gm-Gg: AZFdTZfOL0V17horlqtOFPM61jISIyHXZ/T2G+R5DpccA9QCVXPOGiFJDdApmHKwZYq
	FbDuLl4GEWO/VZ/6UKnz1l5m0ds8thh2IqO0S4lDpjqYFXjw5f6k4icLkiwlhlGGsKHlh8tjT9d
	uPx14OKYGx4vT5fOSbdW35k44XXL2AHNlvVArFf2ie0dNUDn7Ji5Y4YdBngQc4S3mwPpRtg8frs
	EKbg9D3+RXpUW8sbzRHfrT5k6PuAMRLdtQXXC8IZtMObg8NmyDGY2vKkMy2V43lyzH+ZG/Is3/l
	8iDrNuWwpQ8HokO3N5DWTYAhnreCLFMcDb/rMxcDS8rtEMjD8hoCRDI3mBzag0XUEkRpvVrML7z
	ftBCoeuyfw4VRRGWjLUTsIMpvnuPKAvevY2AalPk7u6Cpj515YjkWGXGzy7bHtb3S/EagMzoc5p
	MDG6osp4BOXTId+xIrtYTyNnfOJcv9P1Fw3jfSSQDaMlIsla/Ao2xMtYgkvn8TKq3BKGKRsvb2P
	6vusXBo/Pi/vqmne9raVaKaZSRlfO1+mqvDlr5xtJ3r6AT/WclgEGSanzYDN23aKNQKDq+U4PiI
	KpzSREUX18a86/CvSt1anasCn0uSu+WHlIT7GUmqMKRSBsxd8oOEd5pgWvQkBg9D74iqUmvTO46
	r8SeM8hUBqIzDQPz461Ni1on3NTvf43QIjdLdEwCSBq+3Gr+ccgLPT2cv9nmAfXEeYhg18Egiw1
	nbWZIHbplmGwBMQi3ihogYvZ+fVJI6kJXuY9AuHlKl1cVTMvCu/TALa5VVcPRfn5b7vdxHNbCE+
	RWgicIBj/zVFWehnkzyiyGw1HF+oEfRpMsrL7daRzqh2Z+AmuCg3Jz7aA2PGzoEQTkpXIlBh1kt
	c9oWnuR0bq/1fj+cg0ILQdgObq9SgDIq9A==
X-Received: by 2002:a05:6402:4510:b0:6ba:6fc6:b27 with SMTP id 4fb4d7f45d1cf-6ce6439d32emr593156a12.16.1797679568034;
        Sat, 19 Dec 2026 03:26:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267a5sm342035a12.21.2026.12.19.03.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:26:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: alexei.starovoitov@gmail.com
Cc: bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel GSO in bpf_lwt_push_encap()
Date: Sat, 19 Dec 2026 12:26:07 +0100
Message-ID: <20261219112607.2588251-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
References: <20261218184532.1340667-1-julius@bairaktaris.de> <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri Dec 18, 2026 at 8:58 PM PST, Alexei Starovoitov wrote:
> Unless you tell me how you're using lwt_bpf in production
> and actually hit these issues... AI slop is going to be ignored.

I don't run lwt_bpf in production and did not hit these on a
deployment. 1/3 came out of a review of another series of mine, 2/3
out of testing GSO of forwarded tunnel packets in QEMU; the selftest in
3/3 is the only reproducer.

The bot reviews also show that 2/3 is wrong for fraglist GRO packets,
whose inner transport header is never set, so please drop the series.
I won't resend it without a user who needs it.

Julius
