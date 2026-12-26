Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326425;
	b=sLFzq1Tw1EARtXPtF5u7YAWgiKxUHL/w65fwKU1bQ96ZeGQ/RfeKKmP6yO9ImumOgrVK
	 8+vQBHnXoTMnZTdpQBV5t6MJCsm9jldDtkZ2WsEM6NK7ADU1QWNk47TqMwX0cba+1y9b2
	 pkKOqLqvBW5pViG1+OYRqnIxSgaQVnksA0ZYrrxYBAJ+tG8W9i+4+tsjRUTjrV0P+vX+E
	 KCec6o07Ed+4i1RLGnCNsj9mP4Za93BTg32GbuF60LmOitQhGujRP3ZcAtyiMW5JqZuX4
	 d57NQghgX+4aneovCcxzDbjuBINVDYE3G4fQ6L69g2Ol4guGcjMXQHe2u9994QhmHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mU4Ppm4oRpHjTWK9HMUMdIlFtddwZx/A05IMGQwdMVA=;
	b=oK/vFKsuh1uhxjVExSYNWpj9jlshw8v97N7ix/uh9WTT3+qHlDQm4HJ4DI245E/L6/+x
	 mdzZUY2n0SvldgXxykyyn/C/m4jZfHRnFgSWUUdYT/JA6PFT/FlPKz9u3Uw1xRg3l/MeG
	 wAk+uHjZS+ImElnv5EeupmmK9hPUMBqO70fM0/EZa4Y7L7xx+kKkEG6f+2Uv6px8oQ9w7
	 7jBmYpzdEk/+YJ+IX6IIJixhAzDKslyDRSXS4b3INkLMP02U1uNTB6Fxpser6iHtfx3HP
	 AKNGAK/d7+2RFHlTKIEqUsk8+1BrUzzHxrHo+TJoStiq8su+PYiwpKfwVO8g1SgkJ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b="Vp/7IzWB";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5FE606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 23:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Vp/7IzWB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso39758885e9.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326423; x=1798931223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mU4Ppm4oRpHjTWK9HMUMdIlFtddwZx/A05IMGQwdMVA=;
        b=Vp/7IzWBILicdR6dDxyyjt30/lwUJf2yUK4U81gKN+v+NdHVYFHtyTKOCauA31Zq3z
         XUewFJFOq5Nxv0PSoY/Pn2RoiaXUKrSdBPc3SccQEaGsp1KJn2XQsB0Vsji6Oau71MH/
         NwP2UrsVA4k/rNrmxYHzK1YakU8yb1YFSz+so2zQK7M6VtGCU320uyy9Rn5p3bwgajsH
         hsDvK8fI4IbuOx9VsKf4BNu+5xrkvkGzHt2JeB3cdOUnSlfDNfr6eyyUBE0qnqU3oT8x
         I+DPwArZJ9LvrxOYmVFDUTIwE8JK9bi/b5NPdIK7W+gPSx2qP7MYYwpDz4zVj7PTiJb3
         Pwlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326423; x=1798931223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mU4Ppm4oRpHjTWK9HMUMdIlFtddwZx/A05IMGQwdMVA=;
        b=0AUuKAFGdhAsIln6i819KAxI8nKQymNMlQKhRLAUaQC4KH6sZIVO8vUunf/8UgZr3q
         H4YjgVXYqMTINahCBkYsKtucHi0OgjT5IPuOIy5XZ5Agbb3FjpTJKW7LpK0xQTL5T3/k
         Ou47rYuIIwF8d4u5KTcvEMqgGZpcn4dgg9Rm4uk836zM0+0ynqtVJeiuTiGbaTbDR8Tn
         0peRmWpqEC3vac6kILqjmeT0UBJRMTjcCflBj+mk6mGrNLe12XU4+xDeJPPQDv2G3CxM
         0ixRZUUIOWNc8fB/VZeEt1kgCBdJBHAWy2BVaKKRxIwG8dzSkVVlOuXsTjOsrKGo7Mj+
         IKGQ==
X-Gm-Message-State: AB4q+uEvUoYnK00rU5rlrF/3eyHUMWJYOwYst52/ecIW88do6g4HYi5U
	X+mj7S9O7VHZZAX/xqLerjByGr7jIHrIN9zYid53jjjXCq2x+puEnP6J463+k6TmDqw6s9ExdMC
	6ST+1l/NeVuo=
X-Gm-Gg: AZFdTZcWiyoPRkBx69mS1zmGVB2TXKd5k8onPF2phHv/OmxGpeiYEIken3+puB24O35
	Xoy1925/lu04Z8LLu/uJ54+QioX+JlyPPK2QQrjJUn7ixc5MEUHdAbL+vxyEE/jjU3fMdNHAwbK
	gnwQMyeE+oZlUGD3ZBhfC8kZ9PRf03Pzw5Pjp5fSIlKm+oF4WQtE0gVmAqMQW+/NZ97jB13yrka
	StIihHdXF62UnCWWicrMqMH07nKnfhCm9tRfnC/CDOXWHNUAee+WbJHL0yZo3mm8glVdBn4neHH
	Mp0btybYMNlwfyYVb29E3xeGXTS4SEXiep3P/WhqsFdGKW0bY0JKpIQd3X27fD/9wyvFRFrurG+
	Z0+rjTRYCFXTKFCmV2wuSBY9pTsv4JvHU787YwwXtgJK3giCQvJT3g9FRGYIi4rtqTqKPqYPm5d
	LbTK9kNOxSN85dP5nY7p70tdGLC1tcxCnG/s2fXxVy1bP/HOyw+wHWXYqkwqYP41D6snNtYMxu9
	ugRhcDf4Spcia801OiGqg8EO0roZ3OP/pMx8uv7bDQGCYMZbrdTNBi8In1OLc5hfdBdqddyKpl5
	409OrqIrJ99dj//AkXXNwBsGy+QJVWILL8zkMtGkV5DehY8yUWHH7lDNCjltr6FoY0anSHOOS+w
	jMUPdlY9+4cg6eHhVehUzD0ld3CvAq0ME04LOgofVIpi45Vl142JOm5aULycVq0t9LQwsFLjgWM
	YZ4+1ioNim7nTUeonzfRiUA29vI/RPWa9y8s0ig5f/sWoasZFDRe9THtrMokY31rlxEOY64mhZG
	VGuOPYXYjwTCBIpJvvESN3ik6Vv2UX3JIb7xIJZaX5flcPi
X-Received: by 2002:a05:600c:3e85:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bdcf8cf2e5mr257257135e9.23.1798326423114;
        Sat, 26 Dec 2026 15:07:03 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm420634345e9.1.2026.12.26.15.07.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:02 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 06/15] bpf: Search the equations for the largest offset of an access
Date: Sun, 27 Dec 2026 00:07:00 +0100
Message-ID: <20261226230700.41796-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288983@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-7-sebastian@sebastiandrazsky.com> <sashiko-outbox-288983@kernel.org>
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

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Can setting end to max_off + min_size here force an exhaustive equation
> search on common stack and map-value calls?

Yes. In real programs it does not matter: in 4136 loads of bcc, cilium,
sched_ext and tetragon the search never found a second form, and it took at
most 0.02% of the cost of a load. But a program that I made for this, with
55 live sums that have the size in them and 50000 such calls, loads with
bpf-next and gets -E2BIG with v2.

> skipping the search when mem_reg is constant would avoid the regression.

That would refuse programs that v2 loads, for example with __u8 off, len
and i, and a buf of 64 bytes:

	if (off + len > 64 || i >= len)
		return 0;
	bpf_probe_read_kernel(buf, off + i, p);

Here buf is constant, and only the search shows that the size fits. So v3
will look at the ranges first. If they show that the largest size fits, the
search only takes steps that make the sum shorter. The size alone is one
number and gets no shorter, so there is no search then for a constant
pointer. The same holds for a map value with a lock, a timer or a kptr, so
v3 does not look for the offset of the field.

Some programs that v2 loads are refused then, as in bpf-next: the largest
size fits, and only the search shows that the call does not reach a spilled
register or a lock behind buf.

The program with 50000 calls loads with v3, at about the same cost as in
bpf-next. The example above becomes a selftest.
