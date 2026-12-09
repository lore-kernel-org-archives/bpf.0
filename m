Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847565;
	b=m2nTNYb4TTsqNe7t8jOA6eN0k7odBdmBg+uk763v+4DbuVS9QHIZ06l2SoFsYueO5vYx
	 RqLzi6knZyhOaPbmo2njtb0pt0I86PFfM17C7ZBoEW5ZdufyvFg+DUg8VPo+Z5Js3/utr
	 uTkEC/GWjHXg+EM9SRPpqUPH/tl1wRGeN7YoX+XRsPxJt8Z6tcghilHacSuZ7zO8+OnY2
	 jPKgSd5p/vTwVb2leoHt52SaUYzVl5wW9HA1Fnrm31nvC3UjYBY/ggF9fWmQuIXp/7bsn
	 eGOZtJruQVHHt28BiynqrlBa+gcUzzu14fiAmpHrlOsT8QenSwFAWf/xRmhqd/wZ7WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
	b=0kkPnIOVlFSlwVykXMAy7fjELSKkMVI4nvBZZ8gy72+ABwOUlSKZfsPn4bluyIKvtTtr
	 4bQJkn7Lwb4ze0UfipIRcfB4PnEIavS+4t0hsphxRRFV50fj7yf4mNf08SR0sBlPETG7m
	 MPj/gJRiVBB+oAc+cpz5NGSSN2Cx3L1kIcJ/hbZsdE72DGymsvB+TM3MV/rIyIX8jzXqd
	 aG1yyQkh9yJeH/MROgrniF63OX1HUGwIN009jPk1eItrhNPdjZTB/OHVZaAQpOQrfJmK8
	 WYucFUqXTR3053L15phYPA81G/1xHNBIu404ruGi0y350zaf8hKc5MTVEW5oN8qFtsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=c473jT5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC54606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=c473jT5p
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f07a960666so11469025ad.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:19:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847564; cv=none;
        d=google.com; s=arc-20260327;
        b=NTJNlIqmBaBOZTTHPJNXxEr5qpDvzO+845xsGJmGRZYeq2GlE5YmPbkSUmoHfh+ZFr
         ycioUvCnK27py+XWj8rsrKpqwUySj+ekzHZJ+xlBm81Anur97R23veMfEGDDlbqJr+BU
         Qzkl21MLgRqBbPtghCeQj5j/DnhUErTOyeddk3th3VcF9elevpSM1nzA7u60LX/t/al7
         3yJfo6xJEfSqWuf5Z82OupstWtCQRF31KUBJ/WJqMALi2sAoOjfpQD5f1Z6nkXnNXj9B
         hAf8hv2nPzbvG1540OEp5HVR01Z+9WTTe7MsVIwINGoISqYFiSogsa+6O1+VEhcynsfD
         3uhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        fh=9f8kHcPLeRVgyKVXL1pFBI/Dc1+z0uVTs3sQ8RZV9pI=;
        b=GzuG/L+nprdK/tK/UgAXwhDet3CsFWw7pdyLYVKv3odpLzSvlwUj+BeEH9h3lgLjYa
         TfAEHnoQPoSgsOIYiS/oBzIHvWkN2maD3aVG17XQutS/ps6hmZVmQmlQ4CzUjG9y3HWN
         c1kn/xkucBxnFlO4ke7Yne3waCwK4Ok/NJvHptq32sFkv3frpLjqFjQLuhV9ingbAMb7
         Z0jXFLM5Wo+rCE3RIbFO29tjBZl1ET9+S+nD2KQD6xjQ56feBVL8ik3rYA3i77D3w2th
         xio4aC1ne56PxfeGUfzLVR3zvkyUs+WauiAltuJ0dPVNiDyVMdGqfb8Eg2mKGd0bm2zC
         C3Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796847564; x=1797452364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        b=c473jT5p2pZYiFYPOD6S2S8sPcjDgrk8cQ19LfkZYipTsYV/5OpiMg/bVK9ZwK6rHR
         K+B5m5drkDv22bhW6y9UEeYAPGbeNpju7JeW7TQbcwotJuBfh9HCStaddfWD4bU3VZIa
         yJQkmZaIYb2zYsUBIzg9+ZbbArWGy7qPvgDRAKlj8brT7RloAolxZuCEBjv7NwjzQwC3
         ozNhGhJAiyyIdL8QCwevWRquCL8EuMLJzlrbRyY8zokLDjz9h7zcodd/N2OoNE5P/S1y
         hMzRbJAMK8R0FiR2UfxiE4GEYfpgHtVct1eaX2QPOfMmYnJQQU6v9/4qYtwKY7MmsgBE
         VZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847564; x=1797452364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        b=dAGLWqpq/hDR7HF4pl+ZS75z/hmupe1Twrywc6H1LTzuyQG/EvWX1SNARg+yP4lKbh
         go9DZ660OMnw3jEQtG7q107up21DjHhF0ZF/YIinHTEjto2iPbeACW5FE8orhKtRo5bp
         zb/Gjv3rTrzClgzsJ8udNUQGOrGX6aiRfXyjK+OzwVx7hsazTR/sHn522cWFSoZqS0E1
         c09DMkitlgmNQL3bNgFUABXq5Fc6peyVp9p5/SwDovGvXaP720q31yfy3LN7sfAOTvYj
         HCRka/d6QgO3PxJFgGLz9xytx4dkbJQx1BP58rD0D0F6PU6hpoPoizBoNb48o5QbBmIo
         UVcw==
X-Forwarded-Encrypted: i=1; AL+hErF1cWuw/wHyaLg6LCUmkFHE/Czxyh2CF6SU2AYRb82H4fS2orebtVpe+8qhYIR7/BIOJlw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbEP+2bGwf9sR0ggtyxLor/1oetZOnT2qM6Hp9CbPfUEk6iCLf
	u+F4Cf94sxQsHuKwUGEOnoPm/kl3PvLXLXmNMpZEuBys7vnlEqABaejP8JpU1l+/BJ171ScnMWL
	iG9AdHqd7KrYVZU5hFUKzifylTrSZum6kr+RC41si
X-Gm-Gg: AZFdTZcrTjW4NGqdH954fim7JWMY+GVzJeiljAcykHQduX6wvLBKELRu8pjdwb1Z0Oo
	w9daIuP75FCJt0Hihk57towtDsP4fNU26mEUyp7Tdbt36xOI9b0X0pbzvCM2WwFlF7S+jUSZTCs
	E24qFnH47hM3ink8Z688JeMjSM1qUBMttlR5lYTwL0zVwWvo/zBk/M57X/8nSbEYOSFT01++iX2
	jEHzfUX4EhbQhDjAuum2N5ddEjY1j/ka3u1/Phmhmt0O2eDc/oqED9rMzJU+oHhWe2+PKq1YHG1
	OvrpQrIpEwJz1KiXQNZi+CkHv0Qcn3pk/ca4iNU0vpUxMubD3B83OBnhh9uLkp0DF3ch22zFZJd
	5ucf3usQ65LrGi3Zl98cCICGt3p1qRjfG2gkNmSy24fqnQ2T015XvSLYHzNczN122sj4k
X-Received: by 2002:a17:902:f60b:b0:2f0:6576:2815 with SMTP id
 d9443c01a7336-2f42c34b922mr38269465ad.1.1796847564184; Wed, 09 Dec 2026
 12:19:24 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com> <20261207114433.2340643-5-caixinchen1@huawei.com>
In-Reply-To: <20261207114433.2340643-5-caixinchen1@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:19:12 -0500
X-Gm-Features: Aa3M54p2l8WDMy-AuAmfthS4_gazSOfs3anQSDo6sKOTBkN8pF5jp6qcJOFL_xQ
Message-ID: <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
> The type, the u.reason union member and the audit formatting case are now
> dead, so drop them.
>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  include/linux/lsm_audit.h | 2 --
>  security/lsm_audit.c      | 4 ----
>  2 files changed, 6 deletions(-)

This looks fine to me, and we can probably merge this regardless of
the other patches in the patchset, would you like me to take this via
the LSM tree now, or would you prefer to take it via the Lockdown
tree?

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
