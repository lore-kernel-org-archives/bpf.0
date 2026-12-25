Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209965;
	b=Nhk9aW5fIRswcaInImDXb5VivdQJZeXCJooqYK8caHUdVsUSBCyppLzjWTuZ7o217u6i
	 g6FhgLqjNLGVAZvFMBcy2A0+QCYwPzSZPhPhE8ADl4oiN9EQ28Cr0Bl02iXG/hcZz/gdw
	 dB75Gj9idSXR42ccW4Mm2DRk/60BxjBSeTNFIfU1ONdkYZmAavI7PDjqDpOzTYYM528ea
	 XC6LGW3D5oyDA9joXWORpQCDXOmB+C4gkNUNKwbt0dIHzMz0/oWndImHt7MjHCld/V0qA
	 MAelX1KfDMvpYQZn3b+53a/NNsLSkeztL604ZY67utXj/bXHU0ubL2CD+Eci60VJGOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ceq6ffaMo6nVPVYFW2aAfspB0qsiJBuaOmb2CFhbObo=;
	b=KGXPqAl4vfBTp0P47W4B5tw+XF57cgKsAPBUqjbO/5jzyjMKmNxA9gleDOz33R+le7HF
	 OP9n8Sxs4oX26eaF6mLHOJbgNVYuS/Fi1v8bb3fetWN9HRC/lCoWoi2XhQtMuDPtM6BB8
	 rfWiAylU8iU7A3EBopLCIuGw9EGbz5NJr/F9oPjaAnD3eXS5eo4UhBfhYDE9GGrVblM/4
	 FLsLDc4WSR+Yk9yc0qTkoxpTfb8slGhYzxWXBQtYsct7cyaI/s04ygJEj2STL9bYxi7An
	 s5yEfVSt0w4frgv7GAGzA/i366/Yq2S8dEsib5fvZ/7PZm0aFTGEUdSu3RwlErv4Ttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=dG7Dab8E;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D3E606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=dG7Dab8E
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efdb556955so1816426f8f.3
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209963; x=1798814763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ceq6ffaMo6nVPVYFW2aAfspB0qsiJBuaOmb2CFhbObo=;
        b=dG7Dab8EX17ezLOceyEyKES84AsGg+OJUi939Tk8vw3+yZuxpnDuOQBwHxxe3PZskQ
         yL3rQcMCL/wizC4QL/IQfGU5DOF2zSNyCGtqDVrFng9kVDo05p0VTpWAPLrw73hWg81i
         OZVr/VZov5GNYLjuZ7Tv4wMy3mHYNRmoJrEpsIT+9ZbyF/XyB7rIqA9wNUM7KpV04RIl
         KE/B8js9WXKyD2f9FsnhmhxmDcUCAUtlsasEkfFaSDl2GpDFIwAsQYcrN+600sH5T8/I
         QDTOz5gpu9WWWVCPFMVQXqrPruIiszXQE1A7NlmotS74TlR0i9Mrh3ejG4BxcXPPXp0L
         7JNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209963; x=1798814763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ceq6ffaMo6nVPVYFW2aAfspB0qsiJBuaOmb2CFhbObo=;
        b=RO9EbCRWHF5Pamx9VTpDGZ/7lVtnrW2EThQFwtYf6JaCfix+WXtb1zvVof7OvKRcYw
         NByX/ZgkCpLZ1JbMrlqPR9BqTOCFBsSMYXfJcNbjkoZ8X61Bt8LYcns5WpXvDNfxUw0d
         mN6DXb+Y85Mp0uA9DjgOAuBFv6FIfxenYygAI4Ty1nJ3xEVmKH+hPeQd41mpazKNHSAn
         VmZ2ad9WaepH01yepeqsuEpkl6J6LIBur1fOGbn3ZO2N66drDW2cFtdFqp7fGMs8xSGg
         Apxe1epXIiqt+pIlmLM5qgcTimuac1KduPnnG/i60+gYZAez5DBPp/7hwePWpSpUjZMo
         my7g==
X-Gm-Message-State: AB4q+uHuddsjEChVLmySjzFNgECU63fcVhBol8EqQ3W1v7IKJq8EFaab
	HrbTzCk/Hf304b+6cJdJRwuekxGpqZHdhJlaYmKWitVkv3MELvet8AkusOH5oqldtTJa
X-Gm-Gg: AZFdTZdbzcwvz/2VQm2NfhEUgof25gLlDXp5j59h9h6HjrusS96WxJWBS1DBQVpLuzX
	wDTKL9ID7KxvXqe/cWoRyUFgQ5JiBoEe77i7DprAgieyoqQN+PPWClyqZU7KpyPs2CekdobF2qu
	3L1gFkisNU2DtDlLXEBdb1aKX2ayBaDp+3CdYStktbOxofjSKNWHwtghFNNZkmOidCR0nGpplUv
	Itj34CJpuS6nc0zLAV34jOYI77gXYvOzxgDTu6p43vhZV05wgu1+1w7v1wsCrZAd4X+k/73I90a
	y8lp4L1myXnhwZ10CyMwHdanAFWLpOjrbWhov/nARxN/5qSuyhO9jjSm9btzWJfWD66+/BbCcMS
	Qj8048KtCfAe4w2poP3nnWPQvMyHp+scmb3ENhlK/1d+H6DWwUHVNI4Orgv7TmR38psl+O0b7Bv
	f2/UBUWHY7qn/5yoWZHdT+mWnm4zgQswLnmgE2e+HjWy7aPc0Cv/85KF0O8LVXl1ucDT7QxSMoe
	QRu4Y+bhVr7Q2BTbnETFHg4YqwXj6/+Q9s9WGTLrRIJu0xr7zrMXjOOQQshl5I2jzrDMjQeJ8pV
	1nIzLyatWMtqctmnC+USybpVHEMHWG8YCVCXYgOuFZEtQ4z1TVc4s2GrnxrIGBYnFxz/jQvMqyV
	imYUR0wzmZSTrd4F2oOkfTgug2uVWCYjGNldQ1lO2ZoHbpi/c+49Ub8Kh3M6A8oO4MHIALO0Sd7
	8Cx5kGpdF2Yka9CjvB44WpjLkSxLOgGRv/3HrE5COZs53NySJNiQ0fkfLMDQ==
X-Received: by 2002:a05:600c:3b82:b0:4bd:d2be:c872 with SMTP id 5b1f17b1804b1-4bdd2becc36mr204962375e9.0.1798209963258;
        Fri, 25 Dec 2026 06:46:03 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm445706755e9.15.2026.12.25.06.46.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:46:02 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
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
	martin.lau@kernel.org,
	mason@kernel.org
Subject: Re: [PATCH bpf-next 09/15] bpf: Bound the part that a truncation drops
Date: Fri, 25 Dec 2026 15:46:01 +0100
Message-ID: <20261225144601.26691-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <0f4f104c59d211f7a9329cedf5dedb695e84c6cb81be4bd060a82ac5b748d484@mail.kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-10-sebastian@sebastiandrazsky.com> <0f4f104c59d211f7a9329cedf5dedb695e84c6cb81be4bd060a82ac5b748d484@mail.kernel.org>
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

On Fri, 25 Dec 2026, bot+bpf-ci@kernel.org wrote:
> Does this check find only a quotient whose range expr_low_bits() left out?
> It returns true for any sym with an unknown range that appears with
> |coef| > 1 at any position of any equation.

No, it found more than that. Three selftests that must be refused show it.
Their insns:

				before patch 9	v1	v2
	arsh_of_range_over_smax_bad	28	41	28
	signed_low_half_bad		34	50	34
	write_into_low_half_of_spill	22	32	22

The error was the same, but it took one more pass to report it.

> Could sum_lacks_range() check that the sym is the quotient of a truncation
> (sym[2] of a non-op equation with coef[2] == -2^bits), or could
> expr_low_bits() record the sym it leaves without a range?

v2 has the first one. It also checks that the low bits are zero-extended,
because expr_low_bits() gives a range to the quotient only then.
