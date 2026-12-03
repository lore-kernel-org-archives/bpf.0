Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262700;
	b=ShFXj4VpIJqbvc0epfgLMzmioZIW77j/zHq8zoFUjoAkssUpt7xreXBxv0vKSdnukPZk
	 C8jWqhijklrLvAHZQ6LgxAb81mInYDEg1PyZ5KlIv60Lv3E+MHk2lDVvZAVnbAOZWMXFl
	 bDLx/Pij8lLRTqMZdM9FviqM5nXWMnq2cQfEaDPNyQnhErVChO598u2VmyPYJB6FbBBlB
	 RNQqRb11LbEWFOCZH4tFMn6TZ1NLgCpONNtrIk59iqDuVt2YrAVThkr0yj9SamK2OlZ4g
	 lDsSrkbahcgghO870++XVcPhMxFOYPKYndT8aCVkU3f4yvFDkGg8cd3ARlybmEqEG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
	b=DhVe/hi39oHJpLRYu2EvTCRIFlLVFKnT8uy2+tk3UKDPIfVv1RMlTrcrZ/XJ0z//e5Z/
	 wnLTyFB3zNmILrpxapcfHD6bVPd3ev1Fp+StVe1FCIC/6Pol4eGv2aHkRgD2QUKQJIPY0
	 zlbl2IMzyfQ6k8y5NqNWgHx5gBgi4pKxGeas1WrE2C6in1bLP14ifDPb6LceEQ0AaFVuA
	 ss8qdUkWB/EynSHcpHPZ+fnlACubZyop67xi1scL6IFiLMsPEM5NWxJkzKfGrSG+fju30
	 FShmIwkoLPJfmkLQr0zCV2BwJrvdgEUp1ooLGUNqJpGKZWSYc3ZSmg6x+lqxiq8np/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmFlC5W1;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E379606A32D
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E379606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmFlC5W1
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso6843312a91.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262700; x=1796867500; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
        b=HmFlC5W1hAQ0qYKuQCS/76DjLDIXR1e7SX1kpur3M63/sK+EnFSyyNP/4FErJQkd40
         aIp8/J8wLPIVY9NhU88F0BdMqAGfCKVXnmxTpiY+4KAAp2H7KCiUA9+hIiiTUiptT4xo
         e7gr4mds97n78CkqwEw4m2SjYGIc+GkJ22z/mhO2B6wG+CDXtlGbyrJB/Djj+UHaUWKF
         4m9xoWWfqjwaUeEyA7GHXx+jrI/pJgCxqm/wIKkdfTpJSzFWdJMjPS/gxH6k37Dmavsa
         WHRYxUe0f0a880w9+XF84NK45oM+bp0IOb1y1qg1HhNoFO7ZXLPwYogUAKbidWe6D5C3
         jRnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262700; x=1796867500;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
        b=GdH1TdyiIJX0VWgSXbxBQE3nAwQesWDttRB7RdM7/D5wC078ujwV6CmnXugnZtC0Ng
         IZHHhyBfw3PZDFfFoKXyGIatbAqrGIfKEGwOUmv8nFTCVtfWVV3sEzADcyOxCpiDbjoW
         LwO/7JYjFajzEbKyH62CKIDBtN5EiRvxwl7K92PpLE4xCd7XiItSN7IHFBIIOACsct6I
         IbhtaDFrL+WU+GVtLuTjlIFv7LavJqgYk6EMbei57+L9dB2+ofukWioMHElLubKg+Hqn
         ePQQvJkeR3ypiKKDB1Su3PpzsHqxGZysuvoHvFZiMiFBB8SpWMBHuKP55qVA78mnteXi
         Aifg==
X-Gm-Message-State: APuU4Z+wFFs9y9iozDbST33Fzbwy7FC690F8VzK0kXrYWbhfgqK3SyuS
	mRuZyHaMb0ATSHEQLLdzMevpAmPJ12oNCN8qdf5FRIXbH9rDubACj3GH
X-Gm-Gg: AZFdTZcoa4m4gl6MogPNSrwOLe5HX2ycXo0+Fj9YXezUsXjz2Oc3+mhP9p4z4nsJgd1
	7WFZlfN2R3Zp/brMfFq3RmFTb5JxR2gf2On7M2o0mOzFsXi7uXptpkhiFTiXLsvvr8qkQeGBcGe
	RvviizPQvKt9fKMt3+6pOCMzCT1irTdLirtuQL8uVdtUDOxWFpo2ZH10tiPxbMyb68fcLeb4735
	nk+yD+XoEznTwS+DmydkZmDKF2x/NPPQVoXeigya0oxWdGmb/vqRjv+AEzwXPYOtImcS5rjcA2r
	CpVa1jub4xOhW5RVC/fvx48TS/qymuPmch1//NwFW+C13UD+n+XU7SYlv9r7z1ITY3TWXSCmF+a
	OG5FG1/lNdgGNAaeFM7B0QsHrPUBOMiL4m4LIh96fdtN3sbBN7jPQD4vCcuhdMRlt8WM5tOtTep
	sZvreScXM0Mkoiz/myMsfymcd+ME3x1UDrgWuWHlIBvo0vwpyXBs0SAFh7tJ+QmfmTlGazoeW+n
	jw4NGV+bi3OYppk1GAwpMKrNLveONAoTo1IzBhg2QKZfD0tQHbKavNGchu+frJnPZas4ubnbK6v
	msxzS4RGhZzCH8ouOnH978Jrz4h6LrnhdOsz8RKLQKssMkHMEi+GYRqzNqkRg3K4FBCgRhGHCJt
	ns5ieHWZMQ0PM5hfwlMqck4R0YOMFpNOI9xg=
X-Received: by 2002:a17:90b:1a90:b0:3b0:e388:d9da with SMTP id 98e67ed59e1d1-3b41c92ce29mr40434175a91.29.1796262699370;
        Wed, 02 Dec 2026 17:51:39 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm1634574a91.4.2026.12.02.17.51.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:51:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:51:38 +0000
Message-Id: <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 07/31] bpf: Add support to attach inlined
 functions with kprobe multi link
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-8-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-8-jolsa@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> +	if (!kallsyms_lookup_size_offset(addr, &size, &offset))
> +		return false;
> +	addr -= offset;
> +	return ftrace_location_range(addr, addr + size - 1);

gcc moves unlikely paths of foo() into foo.cold, which has no fentry call.
An instance in foo.cold is skipped, though foo() is traceable.
With the strict flag from patch 14 it fails the attach.
within_notrace_func() handles this case since
commit c7411a1a126f ("tracing/kprobe: Check whether the non-suffixed
symbol is notrace").
can we reuse it ?

