Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798275719;
	b=Y1D4U5wZmDlOR6gYnp+ag1tbmy5W+nO8NcRkoXXizGtmV2llnlq7AjEv+L5HNKA7iIKe
	 CwDIFqQPQ0wQT55yqEJQeSGlSbi48qk6GoStKQE5kKcLOKn3K1yRxt2R9Uoc0JuscL3NA
	 ZbyHlamYwDi65aUCiU56i6bZIsp8y5hDv9wLXlp26ZAAjE2nAZJqX6OQgWIxy8MXEws83
	 AEYyfoYH9w2Z3+oTq/+clDJ6CDT2BTTaCBS2YNIgFfloe1QZkfw1mmQg/+HRsKOLB2g9h
	 DB4IAsc59QRe5I6+bgkHNqBHa1O/++eRs6Ck843xJDwJpnmbCY11/xw11bxU6mc5VfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vNT6kEDQfpkDitHcqTP29Wo/U4vi2fHsZMGmsqxFrz0=;
	b=jE2sA9uE3zqEUEFt8oGUtymulObKjSVd5XX2/A0sux5h/yh/UiMUd4HWuVRgUIv8tRIf
	 pHNal4cx+C95NcoOQWGjW2jt4fROxTts2BUrkWEf4nQ+KP7zTtd/q1VR87iaonyuVq1I1
	 EG6ubzr7EssVIeOzgC6pwB6WNn8e3ppRN1fDmQRzBJ2xYw7jatmkUXP25rEKI0Fup/ls5
	 xpCQDcL1sxHugqOJZO39mh35chQ9UnUU5lRL/02tPvVrNJkQRRFeQIxVyhzXVrOeG1yd5
	 bYsh0AGl7tTqZO+AtHwDwYd2ordt44kG3EVYDZCDs+LIdpIDsLS00Pv1EMRWLPZ+Qnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFYz7IuN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7537606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 09:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7537606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFYz7IuN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so27682205e9.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 01:01:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798275717; cv=none;
        d=google.com; s=arc-20260327;
        b=GASq0eUTKlCdsAx4dLSbILP4isfc4UwNNRFSrKftToE0cvvMNfnIoNXw00bL6ljO+H
         brLR/4rz5Uztiivismhw1S8OZwOHI7gnKQYcvYirnHIgAieEl61U18ZhlMVZA44Yk5e+
         DF9K/pRRpnn7Xl6asLQuOF6dZNv+uFA6OrQLxiRfKiKPYTRBisVQd9ah7C+6fVZAprtt
         VIOcMGlqXH542XoX7UvCSCpHzN3VEof9MbvCSdDAn4dRW4KCwByzchKpc7sQFU0PNg4A
         Qogdg/5hKPxUBnwqmHemN7x+phSJ3h11adLczRSgPk2NGPulrGVGvxoL9qb7bhBRjtK1
         yoMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vNT6kEDQfpkDitHcqTP29Wo/U4vi2fHsZMGmsqxFrz0=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=WQZGeMLYMoQv+SAi5wldm8P4/d4aW8UJZn2D79GxntPTpvZNhBBwYFZQeQ3qE3eV4E
         Q52S+HMt89P7Yui9yZOmRyxC15WzfjDrdooHSz18aT5la85nVXVT2PVMym8+yakb1Wk5
         D0HZkpS8uVlem2vqvZVUVyHGvAEg1bkwOmy5fw6DgrAgFlduVmwpMUykgdi6ZL/72Lkz
         s/6yHgnDjNB1MzBLFOTJQxwtxdW7JeKEUxbIK+20RraEYf343YEBo5TUWLn0aJZu9miM
         KuDA/sxcft7MzE1uFZhcvTmpF8UB8wd7NqOFHF9TLvipHxU6f/XrGCNpwLBHZEb0dkZG
         SbjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798275717; x=1798880517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNT6kEDQfpkDitHcqTP29Wo/U4vi2fHsZMGmsqxFrz0=;
        b=mFYz7IuNNveDTa67NZHw608FoDRNAN/Fn6WrtpOcXf92/ALjh5iU0ZOWJjU0/iPB58
         6ukizbe/Am0lRNhIqQkov8i6Mx2c/gwrsF/FO8DK3h9L3TwYS6csXMcMUZNzPrG0zthN
         MndnKdgpugXly+tUryVnhI1wPUHrva0HPOOxmdK7yZjVz//kFbgoq2VUhALknwJi2LCm
         KkxMeE4mhvEfu958hwmOHHNEeqNrvNZ8KjuwD1Ue4A49uIrvIygpFXHf8vylkdKKr9dF
         3Ht4e1x04F4vuoYNSdG93TklAf5hXxkubt823ZhYYIFJxCJZXXS2tjEBm8/Q3J4mgTb/
         GUcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275717; x=1798880517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNT6kEDQfpkDitHcqTP29Wo/U4vi2fHsZMGmsqxFrz0=;
        b=FgwIt4myFF3ueycOb2KyapajcDXQbOKLA/YGKzclPhZkmkGtXC4/V+xkxAgYHkKsyM
         NH1o71jH2N8ArMb5AWB4VTPjNym8iTMrOdDMi+hA4lUlHdLbMXRN+8LNG/i73qvbzcD6
         /IPVSLINTFHoTRiq9NStNdNiMIMps0Uydzu54/YT4pLJGHdOY1rc6+Yn8oUt9kOxzKjn
         PL7VHWe9V8JrI8ETLSAaG+jq/bXM0w0v3/0b4lS8ObYlJIkS3fVQvaHLWqBHTpO08HM8
         KmPC7Ju3HogVP65hzSqm2EXxlzIaaTiH9+YOKmoR6vyby8QRP8+dHQbeMTSMnYiLJYql
         oehQ==
X-Gm-Message-State: AB4q+uGy3yb5tmxcl5+drn955GIOXa+D2On3DNwQxu+RXgBjSjA8zott
	3uh5iq5nrIU+K1FtEkrGC9gYBCwkXRgfnu4ra/hMpKavzbaOyf6+kyswmACeGlIUdRm//nG4/px
	g/Za2Loe3fntnRleWMlehM3kxha9vZRk=
X-Gm-Gg: AZFdTZcpIRdEZHf9cmez71cTtck9BPl6emRhDvUKZZAuNX8R49OH1BxvF2KomO4G4kg
	3N8xLHPLV60oqpIUR0a5MV0WLjHa+q07z8Km9GgomV8RvDlrPXC+eCxjvh8xFV5fqpztX7QuJpA
	iO3uarloNGNXzYMqMSPPY/qL4v3b689vTF4vRWlJBdHjww40I5bCai8wK+6uBvCwK5qjFrZUm8X
	2tTmaYWVAGkRfKS4ekFCwtC5F9jF0xcZ7uXxl5BlO3uRqYjCqpDHxenLkl0ecvx1gMK8Sam1/mG
	X/l3wOg8dWzcv8Wbl6A3FrkcgkOSdXO1KnqHj2hj1hQSGMcJjw/DM8copmqAkPB8RoN4mqNuDgL
	UsbEn26xMJ15EvUBPgq1e3yXoazRgixEn0LJEVuRGMzSKy+s9ZrnKsghbrBKD3QodU32v/99xFO
	H/ifFxCKmTy8vZ8JF6pNuAKhwzd2btxcibjAgNRw==
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id
 5b1f17b1804b1-4bdcf8bfb46mr226855385e9.14.1798275716247; Sat, 26 Dec 2026
 01:01:56 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226063847.400359-1-jt26wzz@gmail.com> <20261226063847.400359-2-jt26wzz@gmail.com>
 <sashiko-outbox-288705@kernel.org>
In-Reply-To: <sashiko-outbox-288705@kernel.org>
From: Zhenzhong Wu <jt26wzz@gmail.com>
Date: Sat, 26 Dec 2026 17:01:44 +0800
X-Gm-Features: Aa3M54o4MqAwS_CGDqDQZgu4pQUWJfLr17IwV93qx-6k2zFCZy6Qv-e767tiQeI
Message-ID: <CALgi0XkaB_3RE05M-C0P-e+4BD4KroNmemD_f9EyrLB2rCHwAw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] bpf: Expose expected_attach_type in bpf_prog_info
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Will fold this into v2.

On Sat, Dec 26, 2026 at 2:48=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: missing explicit 32-bit tail padding in struct
>   bpf_prog_info
> --
>
> commit f25e13f1f7a80fffa8c64ad0514285565deeb8fd
> Author: Zhenzhong Wu <jt26wzz@gmail.com>
>
> bpf: Expose expected_attach_type in bpf_prog_info
>
> This commit adds expected_attach_type to struct bpf_prog_info, populates =
it
> from prog->expected_attach_type in bpf_prog_get_info_by_fd(), and updates
> the corresponding BPF selftests.
>
> > diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
> > index 4cc342c8163a1..d88261897f85d 100644
> > --- a/include/uapi/linux/bpf.h
> > +++ b/include/uapi/linux/bpf.h
> > @@ -6919,6 +6919,7 @@ struct bpf_prog_info {
> >       __u32 attach_btf_obj_id;
> >       __u32 attach_btf_id;
> >       __u32 owner_prog_id; /* the program that has the code, see struct=
 bpf_prog_entry */
> > +     __u32 expected_attach_type;
> >  } __attribute__((aligned(8)));
>
> [Severity: Low]
> Should struct bpf_prog_info include an explicit __u32 :32; tail padding
> field after expected_attach_type?
>
> Because struct bpf_prog_info is aligned(8) and owner_prog_id ended on an
> 8-byte boundary, adding a single __u32 leaves 4 bytes of implicit tail
> padding.  This triggers -Wpadded warnings in userspace code and obscures
> the zero-checked tail slot, unlike struct bpf_map_info right below it.
>
> Adding __u32 :32; after expected_attach_type in both
> include/uapi/linux/bpf.h and tools/include/uapi/linux/bpf.h would keep th=
e
> tail padding explicit.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226063847.40=
0359-1-jt26wzz@gmail.com?part=3D1
