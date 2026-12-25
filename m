Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209949;
	b=yDCFKtQNblgrknpNolcsz4ObT7IKZeGLLHnY38BdPeIhvLywjcxVFYXGLU4YlieBAIi2
	 db3sBrpnVvdZrKFEYd+FuAT7skn/odrIN++oNDWnbW/xEsruinFLbOLf8uedGfynLVCXx
	 DGcFK6UFEYltwctFn445Vs6Y/xqu9KB64XqZGwVl6og21e3lZpf1iPnz0CKGJn3MAE5ty
	 TeygrBqV3GTgyMQWpUYd83kOODUh4tjRtgmH1gbd/t1sLn3S41XTRTVWKjM4TG5x6bIb8
	 5VBBIG1iyfk390dcbbqobq1OQCXbcwadwCYiJusFONOQQW/Fl7vk0R+dPa53SgqUXTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uPa6SDfu6BLDg2/y+mLjtGNxSAO4L+X9IZVZpTC4+bc=;
	b=rz32+F54/pj91rC5cuCuOAkooHsKeDXOu1fIMws1EhXcp2OUpgZIU8sWX8hA5lOUIth+
	 j+NRVViWdMdjz3uJfT3RVqQpBGrbtKoEMod5UFfbhKmB3aWbRF/OOfY+E2+Ghd2fCsC3p
	 msC5gI76hHZKUzL/lbmdXOUCaB4+Mfyi04O4MdhSmdZFFtZ2Mhhb4fXayleqDUe+gOj+T
	 aEZVAvm2gxi5sKXYpZNq+ug8o6MbUygDpWdNduIm/kblS/A2tmidZclidXseyDsnq0y6V
	 eSTJYhyakYc4U74xwI64O1k2xvMMKmPNALKrHVuOGIG1bFe8xtC6s6mczQnn4Bq3zdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=CHU7bPFf;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B17606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=CHU7bPFf
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so25452025e9.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209948; x=1798814748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPa6SDfu6BLDg2/y+mLjtGNxSAO4L+X9IZVZpTC4+bc=;
        b=CHU7bPFfMIg0nbYhinuVk1P1jdyrrTNhs0altVKlWMIX/oJav46RPqCNo39zSq4buH
         Mqla2jFT9Wyow63rdZM94jzc8vfvoHqswx4RmL2cOEckwVecIVfUgjr059ox1WIQiAw/
         EdMR5xlNBOigOOvIvS/dtuwpbLPLX+ibum/mKIocM1HgwYH32NbRh+sVb2kjwDvJti9g
         J/8rDHICdX6KHtXrTVI79f09c1AkaMwT/A42rQqh5hIoMdW4TdtTm9HYflpfEcEfB3Ge
         i5Fxo52qMT/ye9FlxNYLyzxORBp9zZtAPhyWjkTo6em7HIdleqVpik5Rw1cFq+6PEqX8
         qAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209948; x=1798814748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uPa6SDfu6BLDg2/y+mLjtGNxSAO4L+X9IZVZpTC4+bc=;
        b=o9sW3mzA86QSfeJ66OMmjE837Fp1XG74ow19338Q/gEvWm9jl0aUBasOwQ5oTQXQe2
         HOOj/14t4HIowgp7Er1fACvGcqLz1TCAHak7cjZYo8/q5F0R7LEXkhoP1sBFjU00Xk66
         inI+t194TXvaDe4Wrc8OA+Z10sy18UvDpbzJyomWnaJe2T1OUbZoTvotfTev/0U1YjBR
         xbjpGXQ+guHZMsOrA/Q2D39LoJfBpWr1jioyDEi/lmkDR2yM1JIHK0AODeColhaYS2iv
         y8B2tR0WsILXRTLg2RBuvj7vNwlY9HqrGds4oZGXfkFXUVaPEqCVzDkYnAUgjpptR3Lw
         cEEg==
X-Gm-Message-State: AB4q+uE/VaS45GqxWFO1am2GMCM66sfzE6z5a31I+gOYaLFBWJ5gsHo+
	JdWa+S2W6mBQOoKpRNlQpv85mvcUN8/qFVfl6Ib5lSJt/ILAG99OrHXOBYIyVf4H1CcqdWxOnCm
	Xl6hGGyPdvyA=
X-Gm-Gg: AZFdTZcsNs8hD6Zi1Ut7KJ/q0NMsHmhT70ioZF004f/IuY8cSuNIJ62WeMKWci2pkH6
	Wro1N+Q6GFyGJELam4nuG9EPwQz5RCElhqVsX4r+kypbz2Z2RjPYr2yHWV5gSc6XQR4g3hM2Hrl
	z/zJzuxIQGZ2qvNKvll0FGmFyzW/+pwqIjeZEicn596j0txyTDKj2AiOBx+c+XGZDcWn+qghcrV
	s60R3DAhAV4GRk6GNTEs4G95AyBBuJ5FG8mbTg6FWX+41Rcm8ane6FJ2j/g2QAHpRsMzJuK5/2O
	hz1cTq+gIIjwhXwCd+b91FpkQQl9iLx5fedDCVbc2the4kpupO5llPxoNNjPybdT1Hzdo8vjQ51
	UajROnQHg1IlKm5/FUA0tHd/FlYx/CSM0HFZYyTg9/EfHURyS4u6TNvtc/bNCvnncS/oLPe83Vw
	SUNsGQ+L8URcmTUQ3XaAaAY4AtSyozAcpTOEAJ0k4nfa4xY+PAaKbm/ehVQq/g55U8Uc6bYHcF+
	WuyY2KZn3kDI/GmjGZxqXGjkWTlyQbJ4e3iT8M+0INkNoxo1lz/j7yACkWsJDCbFHa5QWmWxFh9
	thAuEvVJntVa7jdCQez026520k2/VwgppNxUt+9Fe5CDEXyPxG00ZpWVtVaQJ9nS1Ew+tznyIC9
	pyMYD/cxWxHHydoWtvJ+sKPJiwwRCICvAqFYbQNHbx0ECDb1rjpqpl2bBHwsWdyHJ5/rbmDVRqH
	hUwpqmypNqgvrqLlyaWL90ieW9XSqTo34ot8og+bzfar/9Bh3sBQu05FJ25g==
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr206621115e9.35.1798209947685;
        Fri, 25 Dec 2026 06:45:47 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm458667425e9.9.2026.12.25.06.45.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:47 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 13/15] bpf: Bound the pointers of a loop that only data_end stops
Date: Fri, 25 Dec 2026 15:45:46 +0100
Message-ID: <20261225144546.26585-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288283@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-14-sebastian@sebastiandrazsky.com> <sashiko-outbox-288283@kernel.org>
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

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Returning early when env->precision->live_types_over is set, saving and
> restoring those four fields around the lookup, and skipping the scan when
> s->hash is unchanged would avoid both the redundant rescan and the third
> flow_find().

The extra work is there, but two of the three proposals refuse correct
programs. I tried them:

- Skip the scan if the hash is unchanged: the selftest crc32 loads with
  3491 insns now, and is refused after 2 million insns then. The first
  search leaves out states that must not be joined, see
  bpf_must_keep_apart(). They have the same hash and can still subsume the
  new state. About half of the hits in my test programs were of this kind.

- Return early if live_types_over is set: three correct programs that load
  with 81000 insns are refused.

Saving and restoring the four fields is correct. It saves the last
flow_find(), which was at most 0.05% of the verifier's cost units in each
of my sets of programs. The scan and that search together were at most 0.6%
in each set. I found no program that this cost pushes over the limit for
live types. So v2 keeps the code, and its comment now names both cases.
