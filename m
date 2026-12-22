Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966104;
	b=HGCvIp8uvlcFomx+Mdb9KihZKyqVgfs2WpE+J62Srjm05P7dAnrArU7yod+Uzty2IVkb
	 CDxsA6ViyLWFbVthkjJMRTb60A4KWmbSG7JqpjnW9FE0kYZdPyCUIvT8dnTsEENmGxt5R
	 7FNJupZyBEQzTrdNqEM6ullwc6ULoYHCb5li4BHbZvIhiQ1eC/AXle5CBrN6CfW3T5P5f
	 FxtKfpxwOW3juqU0kuiyY1kt2OI51yftsZ1R1I3vY8zY90jukhemW/C8mcjd9bRpqzZ9B
	 MbQHmlAIYcuo57qJJXQHLHsY9DsC3zPtqm8HEqueumQcoOO6lxD8WXyml1KcwsQwaVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
	b=NdY3AohANAV3g47W5E5C8EpUWAoPILCOXM67+C8YIVmcdiAfTYBC41qxIIv+ecGAiUUQ
	 n98sEUEo6nD3P8blnZcKlajBh2bdLV3H1WTwlYLovv6+vGLp3QV1V01A7rA2pPL9yZzWQ
	 hnJNqHayRDx3F6XXgqYDVtTkwnuPfXCW9z2inJjlzxMURJI4ISSsK+USVL9224flU012r
	 pg6mr4CdNxr9haNVdNdVTa6WZ4PQva27RSLd2z/SAU6eXpZ/v913Ug5By+fxi+pYMapff
	 ZJtDyH2DfU46anpPi/WGL4K/qcBAt4MNbNpUxye/A0Bvpqw84RVNvFn+WcoTdNEOMHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Quv7dX+G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D044606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 19:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D044606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Quv7dX+G
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso9513255e9.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 11:01:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966103; cv=none;
        d=google.com; s=arc-20260327;
        b=T37PEJEbcHjc2Ivl+NnvR4yf//P2V1ioxIZU/PL6jU5acNVGTjhYnnSSnslXrBG0kw
         yFZznsIqsg5xkn0jRMplclLq2ki7kksuKR8yRxmDmRXDzyXLIP1FfK3vECjebkeldb4W
         o3IIJDJ7a26iD/tzOZWrdk44z3GJ1SRAP/euNE0wbvcUVO8KLUNlJUmJHMTNULydP5nJ
         ld85ynHGnhjr1l5x3Kn3zpzd0PJBhF9F2gYwtICXAW50EaVgAxBTGkZT+tsfUcD7sYqv
         31k7avTIZVUUnjsxTGp9GnI9jrMGYS9C1+3RAwBFrDWpxdZf/8t+TZcK4qC4HBQGY7F1
         sKEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        fh=YZDM6Q1ndZjDEIzRRieEj+ZGY5hZ8xivPj154a2UsLg=;
        b=I+DDgr2QM2wWqhgyJ1iqKW10ZeCEigXJ+87F22EDKLx4Nn2mkJEO7hsFa7Oe4JuZ8B
         O/bJ96UNbIEd8RNgtfCAYNpCp7UvIEW0/5eYNvKFOGL3j4kMY87XgtJfkvwmajyEMq85
         DzZkIfzDH8a7IPoUmHLNeStbRepUWnOT68u/N++earoIyP8NMmpZ0vm2cW6UF/kSul1T
         0/DYImztLG7A4rawjphOZze2Ulj7D27frkiW+U2zow/TMUEvDf7ngV1u2UOUBjWFub/V
         D1P0JRxi746b4hIaqWL+5I3p/60BBPXFqoBc/tMJQDpLx+Ikr80gekWzHKvqJXn1nUDO
         9VfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966103; x=1798570903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        b=Quv7dX+GWmjObGFvGA3MwTcxPCBeMXN8j9rAna2LFZih4tEMD2ilYt/T96gjMVUFj+
         kaKZm5I8jrWn/U8em6buevWVNzxzCVDNZfV7UWyBIIk2KSJ/KKQqN5gOnab3iOtZvTk3
         DC55GTd9/G7E34hRMKEX9hU0oex9Sx5V/gR0VxwfTY95FEBhKQxZZcn6m+Qc6toWxaqE
         l3ihE1WPv3pJUI5sp8XN5fih+C+PKhByF1GEqyQ/ixI9txEYdr2fI+sWM81wfM7Q4+MH
         FfcRFaiLn4O0KzPkBg4NWFz2eD8JzMODlvr8Zd09wDu9nLaitSGyMUlVnM4HjgiUEuPJ
         lbKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966103; x=1798570903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        b=ey/b+j28NhCqRmyR7sLqtr7+7H5/m4DLJiZq9cRZVLJkFntalcMQ7EXVqy5xMNsTwL
         gyN4DTTCfqkxihIVIRmQVoXwgmrrsoMTwVoKwS95UcpcgDIySdXcxqoN6N8bia5AhhwE
         WMOZ97QXdtBAD7k6fGlCntSrWjV96wcjiXGrjA2HlkZCahBqESEPjJoqOUONWAa01cNX
         32SLjoBBozEl0LXKrqFx56+A4al3DYg16/pzP4Z6qyUp+QElHcErbm4TMbyuJjFA72Ba
         zTShJlIICtwscLCZXPkx+WveOvdh+uGvjkRGS6BrBuiOWrLhmwnJcB5tr8ueq3FR9xX/
         WTcA==
X-Forwarded-Encrypted: i=1; AL+hErEg6JKt7wz74PbCT7umRlniu0vBMT1sv1DQ0IRIRF8zJ9e3yBMwKOvGNQJ2IzbztY8Vo7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8G4SqSmtt1yaVcJsi+tMCbMsitloMRZ7+GULi0QWPMks9NWxc
	15miUC2/HRoF52xn21t1dmcQgLoDb7S+VBc7QqRopb8kI3JWe0q8jXPMImTrpU7tcqesGHwybyC
	qB75WtaOjye4HY2vZsJ8akart8MM/gejydQ==
X-Gm-Gg: AZFdTZd2xupqD/Hei2e0BerZKYeVIBy1Cu5xaDRfyVm9DmdT17BLTk1fAHCgcL0jUkx
	cu/QkU06yOwULkeWXzkN/gp2RQWdXQL0JO+OijHpO8Aebbv4IE2z+5mXOC05tpJIeoX0z/i47IV
	l3zW9s9XowE71/U/c9gp2oB9Bp1zHyYjJa8PtF5aGRvoXYc2pWgU4jPuty3ap4caGRImUf/QDFP
	CUdyObYaV4fyEGq2A/mEhZLDd9dtrnybFxnlf1pUCr/ZUevHozMt8D+Bi9Ze8irvpwDn6cx/UHc
	rGKxcwY9QF5yIHGLSEL0BObj01mWbUJE065vGyUuNeWyu8uhVP2jvykIz9AlJ+OR6QeOVshOCgo
	vRVG8XNsQ2TvVh87PS37W2UPTz6qKzvNkI0BaPOuCG1pbU2LlsdxDzqnrijfDgywCT3zDOwksxx
	PdoKfJgD1iQTH/foGZdhaJ+Pmz93QsL9szJmyLYxc=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bdcf8ecfb2mr51058375e9.33.1797966102372; Tue, 22 Dec 2026
 11:01:42 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214202049.2647021-1-andrii@kernel.org> <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com> <20261218171414.GN7232@e132581.arm.com>
In-Reply-To: <20261218171414.GN7232@e132581.arm.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 22 Dec 2026 11:01:30 -0800
X-Gm-Features: Aa3M54pMBYsJKNi5-e6NFqkcV6nZpsC8C7RPdB0zymvUqBbDFsatvRHty7hgqCc
Message-ID: <CAEf4BzZmk5q+ww=sya8rH9mXPfm7YQRMYZKQgso_7BmYy8q-4w@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Leo Yan <leo.yan@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	will@kernel.org, linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jolsa@kernel.org, rostedt@goodmis.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:14=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:00:01AM +0000, Mark Rutland wrote:
>
> [...]
>
> > > +static bool kernel_callchain_trace(void *data, unsigned long pc)
> > > +{
> > > +   struct kernel_callchain *kc =3D data;
> > > +
> > > +   if (kc->nr++ =3D=3D 1 && pc =3D=3D kc->leaf)
> > > +           return true;
> > > +   return callchain_trace(kc->entry, pc);
> > > +}
> >
> > NAK. This is bodging over a bodge.
> >
> > Either we can make perf_arch_fetch_caller_regs() use __builtin_frame_ad=
dress(1)
> > for now, or we need to fix this properly and stop creating a synthetic =
pt_regs.
>
> Just a small observation. In v1, __builtin_frame_address(1) was
> proposed, but Will was concerned about the compiler perform the first
> unwind step [1].
>
> In commit c607ab4f916d ("arm64: stacktrace: don't trace
> arch_stack_walk()"), I saw Mark noted that GCC developers had confirmed
> that __builtin_frame_address(1) is safe on arm64.
>
> Perhaps it would be worth revisiting the v1?

yeah, that's what I'm going to do, I'll send v6 as v1 +
__always_inline just to be on the safe side. Hopefully both Mark and
Will will be ok with that version.

>
> Thanks,
> Leo
>
> [1] https://lore.kernel.org/bpf/avxJjTWOp250aDYC@willie-the-truck/
>
