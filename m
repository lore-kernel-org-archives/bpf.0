Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896875;
	b=Z9YHEWhKs8k4BbNvPRGA5mhQaTVfro7YSzoqUCZ6qvOs/mRbiFl1A8ekjasHpFBAvm5/
	 yEtJTKtIbljJsiu+/S0sdm7ygJ3oKqqMtBi56tHox9G/mWEPlRiZF0WWCKzat8NsH+BDi
	 vpR9+D57sAw4yCgFM/fRTnPlp2kLWOwOUsIdpbwgDSJGlqRA3DJWp7sEB3yXmu7r0SbyJ
	 5Qyb2adOXXJhKCsJqwCnx9zZIfrCfOGm8H/7wt5GBJduQl/dzW+xUUpAOt4y1XM/s4Jx+
	 eYzq/FdfrX+n0wOxN/YgLewXUNZV0Gr+rn3GuBmuxFd4DS1XpHPgyGpPYDhhG9YToxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QxByw4W9RezY+XOb/UUjzo2DG2pjVVmSNDEmkmJX2d8=;
	b=pwMjHlkhNsadIyBk1qr43PvdjDEU13ZaftUJI/cxlOEyOEi8Xc+HPjW6gQOXGbeIxxj2
	 ci/QGCIGwzxIrQQqK+Qlr7PVwrg1v3nx54mc1mvqPXgOMQCsrzXY4kA979WHKE6VP0gZJ
	 ED7n5Immcomzmr2L8lDRe6XKCINz0jSMeycAogA0x9tSRercCmDCQgIHDi0ZHWyJZlOO/
	 +t1fjW0FZmGFuPtSMm8oYDoxK9dMd2mbgYIbi6mNKTgCVLFjpZN8CaKZVaxyOwBsx+BnD
	 DMhEA6CoSeVJe5wqZfnhX8ioV5yN1RrymNfqMpJQeVFYk8WDly5JN/pdzZZ5vVC7ivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WymWSwMT;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E5B606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WymWSwMT
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-588370d9f6aso3214145b6e.1
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 05:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896874; x=1799501674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QxByw4W9RezY+XOb/UUjzo2DG2pjVVmSNDEmkmJX2d8=;
        b=WymWSwMTf6z667qazV7QSkS3g+OOu23iwU94LsjuWhSBQHkVjasUs3EMnumrPAaCC9
         LRZgCb0goH0Oj9vKSdF8kDyLvaG4S4pZQJj/408zckQsi1T6EPSQuEuuvWfsKhkuzouc
         j9Gzv0MFTV9uJhGvttCkQQYLdIfu46G6l0VgiLfR+en8X3ryUEPOUNAyGZi2aoMhN4YY
         0Lhio6Dri1q//lfRpCsoTydQ3yYbUkycXSD4N4KDpvWGFXp9Gp8SfNcYRarndwtvkZj4
         Hkx35QE3JmNopqa7ZaGvx04VWYTwxay1MA30jcseaC2kv/zMopdxpVMrfaghXqxQLofh
         eNHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896874; x=1799501674;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxByw4W9RezY+XOb/UUjzo2DG2pjVVmSNDEmkmJX2d8=;
        b=Tgb41Pv4tJB88yK//9YbJE2Vu67XHFaBn5TOXI5bNnExNL6nhttrRRSYherTwdhpa1
         fP1OngI7gcJfXW3+blLaNdpXa6NtvvW1/RQr9EphaR+ImjlvD2elIIDsbs5mGMutSX3h
         cWB32wGL/7NHfsGKCnJ94ltO116CkzrqiTxQO3nJpfxuCEcL3W7s9+bNiH6rG4rpOOCD
         5gjMQPC73tSWso8OIfKrptRAGS2ERCCBYVF8aj+n7Hafk6pE6k/J1lNDQBCghFhXZPVF
         OqwJAFf2eDPwTlS2Z2WwIt3EkItWg+FSXCL3t6MmvyQFLXV3CNPYxBQZhfJ/GSM3e7V8
         CBVA==
X-Gm-Message-State: AB4q+uHGACV5SgfxxncumrbvvHoG86roEX07LZDQfoZF0nb2haf1MDU4
	7zxgAiXRuChnmiS9KnSHLAiYM1o+wplyNId1DJNRd3y3G89MAiDbECAZbqKbI/8hfSg=
X-Gm-Gg: AZFdTZefmTXxfv2TCQiY7VE2B3UUxU0NdpraJiKsewCxiDRdxV24TcXBU8r/WzwlKLE
	2aSLAJ3ddcuDlixB0ErvatB/61X4W4RbttRqdeX3ziCYSmKJj1BLrzICdgN/Mf8vD07Qz+BJVed
	OBgIk2DLSyWvon4IyCSXY5LVGTCO545RPE49BsHxMAOWo8Gtk8dG5j0a0V24iDvLQqV3EUKgkMK
	CRjPDpqu1BMkF5+VNHEXO6LVEaT4C8A6ZXqRPNo/UqZKPyKuAZN0316eFZsXtomrPL9agwASMv7
	pxN03nUKI/KOL32d5a8+XwtbZeYRCJflvXtJALuKAx7ruTcfcklwwo2KJ7rAcXBX0rkYHJimbJ6
	EoYM6lUMPn+ggx0PKa9/AyfIHeYxLA1qB3NbwrBq+5bCWU3UwzKkhtgjVZ+vepq3UDYIEw5rglc
	SvUug2S58oPJxdjenANPc0bVzqbkQMFvcuHovBz/zD+c7CrfAB2zmTs/rC1WmcgjHKUnkqVJHEn
	kcgPaRBjtCz19k1FFrVLmFCAnDUO9PTHPN/WMfgVKxrwrD/HSFkN2/IQkqg61tkbHoxbnNF1A3i
	RMkJ02MNF4OgimZ22elSAUCUOF716UMahOXzLSRJPreogZYaQ/E9Se9V0hU7ecL+NqNGbMzwIju
	2/H/TZVMIrV2z1efJWLI3p+JmbOAwdDTlhKSzndze9IQeYHl5MnlcPNVD
X-Received: by 2002:a05:6808:14c2:b0:580:87c6:877 with SMTP id 5614622812f47-589a2d4062cmr30791805b6e.26.1798896874194;
        Sat, 02 Jan 2027 05:34:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:6::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm28088152b6e.1.2027.01.02.05.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:32 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 09/10] libbpf: Add ring__new() and ring__free()
Date: Sat,  2 Jan 2027 14:34:31 +0100
Message-ID: <20270102133431.801732-26-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293044@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <602f792f392f5c9c4a6a6f251e3f3d69ea04862a.1798645332.git.memxor@gmail.com> <sashiko-outbox-293044@kernel.org>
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

On Wed Dec 30, 2026 at 5:11 PM CET, sashiko-bot wrote:
> [...]
> Should the error return paths in ring__new() use libbpf_err_ptr() instead
> of assigning errno directly and returning NULL?

I followed ring_buffer__new() and user_ring_buffer__new() in the same
file here, they both return errors as "return errno = EINVAL, NULL;".
libbpf_err_ptr() does the same thing, it sets errno and returns NULL,
so there is no difference in behaviour and I'd rather keep the
constructors in this file consistent.

> [...]
