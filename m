Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209922;
	b=I0f8sF77Kj5MrpsQuAenlDlvVWZqIBpRncyJGQceeqLrfT1OeITVqrAQUnFLx9V55bPY
	 /y6pRNcQkfB20EDJF0F0jw7wvnmxGvzYa6OD8aeHhle3AbEdGsIgHfkoVv/YK5SfCAjRh
	 LvVueItiAp1GQsqsPZma4dn1zCVhs+RN+Lrz+Clea4UBbkrIPiQ21kviBKivH/zlA37Iv
	 0lJqFMHnKybajCyT5RvQWNKrP0C1O8JGxcuK9NTmFaV6K0S4a0YWXzslwPoZS8jIly3Qc
	 j023Yry0GEBtLxRkFkjGVPm/qEsGDbmRA29oJDKXkQUKZfQ/LHovp67awKtAKnl4MEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p7l51wHUKOAyXlpCHUuUHCJfvq0XXM34TSG5/3MamrQ=;
	b=mGv9MqFh8PRnmN6gPjDUcBymAeXatgCNkUzrYtjdDE2EOdilYLoauqxN4OxIFbSQhjGR
	 pSoZXh/Y6bCxBYDHhnMbMZLmz+hAVZiXPJrolnSX/4QieuriMn59bs93nBESVrwQk4DQh
	 JtgsmPjW5/lSQ1feJGb7Nroy7er8cIyUv7Fe/zyb6MmLv2NbhlZecbM/+YSawsIThHtEN
	 GQt246/RMqhSy7mhcg+WnAAqht6KiJLeyrtgkmHOWNBMxpVJsRAKLUD3pKQ7REXl/33uy
	 62PfC9DBX769C12CGT1RkwlVihaGrdjM+9yH9N9QkVa8vnnW/1whkHppQ23zKYw+26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=IkbPLpy6;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72763606A31F
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72763606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=IkbPLpy6
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3181081f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209921; x=1798814721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7l51wHUKOAyXlpCHUuUHCJfvq0XXM34TSG5/3MamrQ=;
        b=IkbPLpy6nHUJrOS0R9QLmz+o7b6A1r8mNDN9iENMrmIZzsoS6cW4zfCqCVEpP9Dh+6
         A+4MGgrubtF8xWVxyEQacNvtJrCw4Tf7NpjRDldMdgjkkyelUfrCejKEFDTn239ANv/R
         hI/ysGLxc86H8thf09BnEP3T5kkgmjbmdrtLYsW2POuvRkjAtrB2IrRBSbIk9oIoa5Q9
         u+1VINCXyxbMc6tpHUvPBomZrh+bZ92YCECmYwjIsPFuK7zQT7BXuZMTG/teRANo/fi/
         dbdY7oo+FcfQ87XTdKwL4fwUvUjDy5ZjaSsCXN3A5MglNCNvnbPH3T3LXC5m/K4Nz7QH
         GF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209921; x=1798814721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7l51wHUKOAyXlpCHUuUHCJfvq0XXM34TSG5/3MamrQ=;
        b=nVoejYBI3jANknSol358YdYmnLYV/5NkV8HnucpwxhYLXzMwnTOxU7cX3YLaFWuEc2
         Yz6GzfVPjG90wb2LVkwyUUtxafakeeo0nM1B3S4AeHDhL8H944vLZsU7rRu/AUTKg7gF
         I2leazI7V9WN/dcAovxqSnc0azybMqBDtfdI0FthfK8DWz3m1CmMfY9wNCpFKsWpymwd
         u7bJ1pMTRp36vCTFnhu26GRGdjRYa+q1pmhPkizpJpkmE9Pjo/dsxGj5aj5vSLM3aMBk
         Ve5/TXBJwmKUOp3nFucd3xNy/k8+wKXgEZbgVFjm4azkwyLGFSy6gufDm4ntrBVp6VHC
         xEng==
X-Gm-Message-State: AB4q+uH54aFohZMZu7zDpfxLpXRleS2Gcvzba3T7619en7XXOiHyAcVW
	pZsHEVgHZoA1uPkPm3XnPRSULuxuMiPREgIRYV70lyjxz+9rhHOUTof470uOCkcayEGoAkzlA+X
	+uYQo7gfqjnQ=
X-Gm-Gg: AZFdTZfMgjMt9/Y6wWX9rYU1thPHdmXN7RPJ4FfdOScdxSUElVuAUiizmQKMcqlFKtk
	peZXl+EOAZMdcSk7q2rqKmIT3RDa13YTLJlx5GvLRDXTfRdnMRrij401bweVfRa5wb7w38xwlZE
	/q3kZPlASDPOiPgysaSuEqXdRUizFb2foB765Qw0um5V86FMxIJGFncevy3m9CzBMrl2kbeqdrA
	Ia5Ueq3H95YqYMW6yhyTKB65z8Qfuhy2bufJHlGL7kI7uZZAKJwHo+T62W957twjbmjxOBcQkh4
	FMkci9c0GafwouHET0zUAvb2shPCi4suZ30RD2aW4CrZ2J77OZ6+mEDuQObWn7iLLOBkEoMT0ar
	Vel33R3gMgVTabXf3vP9xC2YYT+qrtg22/Q61tZVZCmvIJJktjTqJPEkduWtI1MCHHx1NWnPv0m
	NGgZptkpsEJMsME01vW5MKl3Axo9B7JOT6TJmtrlf2YMZF0IliIJTALQ5gjSee6eORpT+bwTYRa
	02M4fAdstsdIbAQudioC9VpZzxsyzUsgKyCKl8SEoIS5SlDyjDhqGNXxKe3f9b4szVrz60TRYke
	wP+XmhDJMWz5WwZgdw3Mf7jreZeBnUZIWpiKoT3MKNOFhUEVZw4Jm5fLB7ODfWqx2SOa4mqBZwX
	GMF/pwO1+NMH7yBUXmG6mN9fTDSy4nHjHReYVRQi5FBGDD8+Jx8uwR1um18oKXHIaqhwU/U1lV9
	6/9xtZCgxz73EMivyphGbu0uc0PRxq2yl+97XODOVLa70H//yDADOCHzptTRJSatr/srBzYWzFX
	vF6Ltc=
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr20953232f8f.48.1798209920646;
        Fri, 25 Dec 2026 06:45:20 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm41191380f8f.19.2026.12.25.06.45.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:20 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 07/15] bpf: Relate two numbers that a jump compares
Date: Fri, 25 Dec 2026 15:45:18 +0100
Message-ID: <20261225144518.26434-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288273@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-8-sebastian@sebastiandrazsky.com> <sashiko-outbox-288273@kernel.org>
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
> Can this loop-invariant filter reject valid programs that tests_rest()
> previously accepted when the remaining-space operand is tied to other
> registers through sym_equations?

Yes, and plain C is enough for it:

	hdr = bpf_ktime_get_ns() & 15;
	opt = bpf_ktime_get_ns() & 15;
	rest = sizeof(struct val) - (hdr + opt);
	for (i = 0; i < 16; i++) {
		key = i;
		v = bpf_map_lookup_elem(&vals, &key);
		if (!v || len > rest)
			break;
		bpf_probe_read_kernel(v->data + hdr + opt, len, ctx);
	}

clang keeps hdr and opt in registers and drops their sum. bpf-next loads
this program, v1 refused it. v2 has your second proposal: the filter does
not apply if one of the two numbers is a constant minus a number, as in the
check for a binary search above it. The new selftests are fixed_rest and
fixed_rest_bad.
