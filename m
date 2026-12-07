Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651892;
	b=FWJpxFCxObBrr5U+bfRRwdMaEituyTNDUYUFsZVGclnuZgwqEc0/w6tGoBInbCtznPAA
	 9EMmPoIiAQkSQHICTww+5kkRgA6l3RwNeY5T4ZuJH1Da/MifIJbJcMvrJutDqsm3tuz8B
	 jyJcICi7rSkRg+GOBNyWAmDZGhSW0cajUcKtkkV7d/Mxf1NpbzR21ZpthH/NR9ICWqJ3z
	 TSqYvvR7G5c9C+nChUdPNjUVbmRvMjQ1R6fqGFs6hiDErmQoAKfJWJkZ5/+/bBFhDNf/r
	 8ZtlTiRCSdkpyrOyQm39UuYLhyGYm6pseNLK5GlRuolLdeOQDga1B10N4ECu5zJ1MHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
	b=UopuMcP9L2b97J1dLkKP+h6Hf0OVG9OiYzit2K+/zSP/xaTsfeYSlZwi/tnVBq3ZgsHX
	 wXrnLCOKT/f10vsHfJtl4qaNQsEIKGNf58L7OO7MQHrRCAMIWpQ7HHj4UMN5ZuHsVZdW5
	 gQ3kdKRHrAddkT5p9R9/ELv7ydKrmcWD+xo9altApJb4S06q063p+NsMo7CegZ0dYEjsa
	 oUnQMgqmik61Pc4Tm4spul7+cKUyOs4PvJ5LIpH9HjnB6BGgVi79Qza7lu/A1I9bX1u73
	 Io+r3DkBHp85kxjsjtJ0z0CHFuXKUoib6s9o/961lOyFFJGIEkLVNBCwWMGyEOo+IUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ti8pIgzq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E898C606A32D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E898C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ti8pIgzq
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3512507a12.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 05:58:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796651890; cv=none;
        d=google.com; s=arc-20260327;
        b=sv7Pq+s/GHCmklMZP9S4UaFlcpoxGPJzW9E4Vd1iIfg2ClxgGuD4dxlgmRXaJx71P3
         U6rfHEXrU1InoiH6eFwbEIwjydXB1ImuwT7VOGi8UWkMvRs/RHRCzsgidEVmJQSWe/4Q
         SEGeWGBEveAf7DX0r1ahA+I01crkr2o5+olD30G2AaN9hr6G3ASoBZGLub2HFB7uZet9
         RVDCpbEOhTGgKcZgn3OGjt8EjHeKkqYxD18SlkyzTZ5/0+38JzjAR1x2bFUXyLTEDoJS
         1CfUNqz3nbxmo3LZixJMC/zbK3HBT/iNPL8sCO/ylT9CdGRBiwQGJyaaMMWHm67fr674
         TqxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        fh=MY7e1+cV5VjAx9wLs8dV6x2DqwZXCPPVhkuRq4sXwVY=;
        b=ez7Xa6KapelZiTEJFpyaUyWq1YmrKGFCjVxpKv/nQO45JrbglDx7+IoPRfCg2SuNSK
         SjQ1S4k/bGDLT045h3p3JevOxlqFvtn9oOqke8SSkAH/b29lB5Q2pFrFO84K5QteTr9D
         wMdKwNaPK8UU4yft+/vldiny9DIjoZj3KIBDREv6l+Cu7jr4AQkWvhH1h4Ip0rms/6MZ
         zYXe+D2I0AqvIkRyBsGl5AP6yUZSVn73vsFIKyoMKW73WlJ53kQF5RcEGpUg0h2gMiVF
         1vyzCItiG/ToEZmjcxzkgVw2Gcc4CdMNc212KJsdHodjQUJTwZIGZ2E6rf4OgRf9d7HB
         ZbXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651890; x=1797256690; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        b=Ti8pIgzq2nrhngCf7sqfhSt1lmkimOHn8SOoaI78phkMZIJhTDLKR67v1Cnhaw6l/B
         HYqRuTEp6aMGejvcrG9NhVKhLVvrhjt+JE1q1fe2up46i1Q3z6zmrCycqd0Z8Qp7vGS4
         VaiGnuL22ZvlweGWXus0fKocIYyhbdUfbyplnGwoL6y00PcWZIzerm76RF3u6jhTXWC1
         OZRyO7dpn+e+h6oYQB4B0B81uv676m4iZ7T36wMi2BIXG6ZkE/SnVQnwq57UYFHSVCKL
         uAqTdDKSaMxhuzJECBEKl2uBDEv4f//OSXjLrX/U7UOjZN9P9IGSkoICX08WxpPjmwiq
         Pptw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651890; x=1797256690;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        b=2sijx37ZXQYWdhLjGrbYxW5NFf0fBvEIWswGfhIbmT+GtT11sAFJUrj8OG17XMTosn
         oyptVkGAtJUMDEISf/IJ2lsevH+2zhWdhWycFcsGRBDwc4rduB1n4QV30YQfMDNH2maK
         SfnMU19QOGKyPVB93uYrwzejE7oKh08O5JG1IBixKpIxMaxOuvzHlxIYmF1a5oyNhK0r
         qlHXl4vuHAGXm/u07rGsiI4GZ9vASypwaTR5PM6lSz+qxk8iqnsAHnQyy7XI2/17MJeg
         vGapa+5Q5BbLXK7iRqC8jcAj1k6xOHm+d7iDcC8OIj7j3dUXq3d6ex6Ch5XScPMeKghO
         FKPw==
X-Forwarded-Encrypted: i=1; AL+hErG052o3p4dMSaf/jpwJhFImq4BiIsHj5WBCcpo44D+c6Zg7Nq7Sp9/aQzfHob/2Xz4+zQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBo1KgTpLEjCnY6xX7hCo/OLoshfhDJFIEr6vW1/AfXV7kecCa
	5yPxRZRP2oRfP5XjnnSchVqle0dff83Vsmv1ru/0UfWjc1/Iaq0lKmuAtTzQWO8llc54DMInHyW
	BW86wqgT/wYpZUtG/jE6uSPrAi84QmUM=
X-Gm-Gg: AZFdTZcaecRYSmZHvRYO8shMHaSVGmTPBqGnfr538wEs0OhzabVHwDQ2ctu8D04sW5Q
	rhPL9onW5IaaLd/TAXgSS1A2EW43K2DSFAkFil/7brrP/STc9xbB/8ZxUbBwSvLwTyAofm+n6fD
	7qjD07sKVf/nVw/0YwrDATWgHz4YH1nfRl6PXbMpGtfdpqLupBRKY5tmAZ+dXtSd0vEDbyQbpZu
	FPacIqvrDDVCqiq+XG2Ap4m+tXsP64s87JX4vI2/kNA6uLXqgjkKU5/X+YUV9KDAUUvB6otJo1O
	JkLe7Z3v8gcihpfPU7ZRN9MEFU6vkCfdgvz4BIEj9ncuVmGHui2DKrCef5e5K/urRzxZWAcElH9
	Eo8zyNYpuKLint+Lx9ps7LeLlBnMV1N3HqDSIkG8=
X-Received: by 2002:a05:6402:c9e9:b0:6b8:a703:8ffe with SMTP id
 4fb4d7f45d1cf-6bcc04e626dmr5424088a12.5.1796651890090; Mon, 07 Dec 2026
 05:58:10 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204204400.87468-1-technoboy85@gmail.com> <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
In-Reply-To: <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
From: Matteo Croce <technoboy85@gmail.com>
Date: Mon, 7 Dec 2026 14:57:33 +0100
X-Gm-Features: Aa3M54rtZE168Uzn0BOqBIGCfQZXMFLNBb5Y1uQRtuQbSMbDIPgg4Mlzdsc-LZA
Message-ID: <CAFnufp01Ogc+9U6s7WAqZfMWRjgFtTgK=cezc3DQUfMrCaPCQw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 0/6] e1000e: add XDP support
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, "Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Il giorno lun 7 dic 2026 alle ore 07:05 Mohsin Bashir
<mohsin.bashr@gmail.com> ha scritto:
>
> It may just be me but somehow I do not see patch-5 in the series.

I received a SMTP error back, I'll do a resend later.

Sorry,
-- 
per aspera ad upstream
