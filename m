Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531808;
	b=q5VaaGE7AFNVGrxUl6BUM/JMzKD3oAkF0yNaoyNEaFxGg43YmUtDnf9t+YX1Jhp6LeQC
	 y0SxAQhGZltgpu/am6LOUqzsJLGQObm2fPTSub+YMwaC/SFtjPK+/v0fbnE1U8nP25Ss1
	 ANI/IUMj1xM5J46jBG5XyIkw1aUEOFvNNOWxprm0wQ+lLQgbSKzpYPOhafZcbJWaf5JRn
	 qL/7NfagsI0AKHfNGGw4fs2iexiXspRVHWdtpB4A3LrvxK6USrYeWmUDiQqdf7GIYCjNW
	 R2moWYkFh3hJqaiRrar5RvzUoAGKSw0T7qUzZMquMfBL4g4cWc2MLWlLGsdXJlR8Yeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QvT7Uujhy7/ssZGogAsEmp7IidwGVorfO7TgqZqicaA=;
	b=t9I6x/MhKaovjqZA9efKbMf4OghI85FHheAnYqZM9IM9C0P35b8Ls+b7c8aI1XDv6dHf
	 w3zkhWORB34TLOsIyXeqM8Xvrk2QytyOPRO7KfWFq8JyOvm3NeF6fGuu4ETqUekj8/RkY
	 Ga0u0FdWm6RCzWHfHsifYwtdsYMzQcUp9jemNSu30ecp0wDKioQlT0Ie9Zg952FYXnHyP
	 n0eZvaLAOiN5dxo7GDKscm+qpIziW6AffBsebZZTXVxmr+GyF3gDYVHOGHldHZ01h4Vb2
	 Sfl5t7i0EZfrn5z52n67ZELb95jFiqSbt+69vv9jLMKJcEN4M7i4ciEfcPpnbHa6rMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NoqXsgu6;
	arc=none smtp.remote-ip=74.125.230.134
Received: from mail-qv2-f6.google.com (mail-qv2-f6.google.com [74.125.230.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E85E606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E85E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NoqXsgu6
Received: by mail-qv2-f6.google.com with SMTP id 6a1803df08f44-921049de529so5224386d6.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531807; x=1798136607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QvT7Uujhy7/ssZGogAsEmp7IidwGVorfO7TgqZqicaA=;
        b=NoqXsgu6sn7GyZ1ap3vaLgFQipAHKRUBHYDWVyZshfbkcxgLo2EFHgqV8XdttiQisl
         fqJ1vAGx7mpI8YzJBLSpNr/sm11nYN+RmWz5vQPtfqJ8EMwEs4JXfxN/4Vnr27eisSGe
         qJwZA8UqU+ETQiW0xIOGP+hf9Hqo6+K+IpmXt3bvClTlW1T1mgPUcCWwMm37DySy2kio
         xFa2AAwxVBHpD3haFhosWAIUIG7zO7RUjHXz+Focgr6xhbr8flIiz1e+NHgX47v9EnsV
         C7sRHEhuRKfclvc38WbwhY3+dGOHjTp7L3dwf/dI0yzJmcl/OYxK0BTN2KhESCBHUTtg
         6hFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531807; x=1798136607;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QvT7Uujhy7/ssZGogAsEmp7IidwGVorfO7TgqZqicaA=;
        b=wWm23kFiN1QHeeVL5lbTxOKPCPdR9Rt8PwlBmmICN8VbVnBbSPkKcU4lszD7oMkWPn
         prrsQKY4GZl1bWwlSttqdHtmnJ9Qwy/ambJdOwRWLCVkOI4vxD8PKPiO/7sBZp1PWkQs
         tuXt65+v1ttLZTo/d2coZb97zo5XniAv1DQHdiA6iwTkofoaJB8a+jlqyrxm8RYPiBfJ
         DYJLpjUHFFTm8DsyXx8cE9U7XbKAUfi7HsqchqvhBBquXiWy1Hqzt2LHHoFngbJfrOuy
         j1PwkZp43X//JJgWeyzL1dKdjH8i7kVpmTm5tBbUhZ774msUUc4FCr6gUeS6UtO+xrEj
         uwaw==
X-Gm-Message-State: AB4q+uFlFb75pldznbe5Q4YfQlblIrK7RGoCAVozfGCM7otSQMPu0anC
	h/DE3C4TetRP8YJK/gke6r2exqmudfsz47jbXieBVGjtzRgXNv+GRPgS
X-Gm-Gg: AZFdTZdDj4Yr7O+RI3P8nGMes7sXTWVKGRva3R8jTjcNm+jYupe/gamlbR7lJTu7Z/F
	HgR1yJv778kTZKHisFCxDAEn5N9NcMyXch+wn9XxN705+VMlwnAqhm8DoMlu62zQjtfD/RZf0pg
	2mixzZUPAT3kB9L1sjyojz+eAr+txG7Wt9ZtlLxcCp6ro5gdggiztDx/Zwgj5c0wfBrpz+ch70r
	xoIlBFWZy2HGdRrL8idloz8cIIGgRdwXzq9QWrDEQO9smnsPBv9Jwmj/PF7l1CBPCwwRDGCTQyb
	KJT6oM73+lZM2oEPq8zIY6oeeTtEWx6t2VPhJ2JV5NWmFaKq2qIprKzLkPhBeTL70nl4UNBBWK5
	DMKrYLBSqrOpPWnaNvrVduJrO6bYmXc4vnDUasAI01g8sI+XfUmO1P8dAvNgKoI3fGACUFDbFJ1
	oQ3/3xQDZxM1kQQiF17vV1qijIj9YJpafFf5nhVKd3++v7pJmBbVfyAoo9zxmTQXrzcFiLYFXim
	6KghicVgDUXHOs1HhFKPxrq8vF4Pt9sUhaTuDjPQJpMfj4zkDVpm7wYFIj9vZTMjm26/2CY9C7d
	GZSwaJIBnZsW9GYWziqiQf8miNKXPRfubiYXCNHgsMPqA2cS9N78PbgL7xs1n+3toYqV+qzH0fB
	iNueP1ggmtrztSvURGnMSgIIiZAyhZm4AV8OsKAxAA+knI+qKqFj3zas+GA==
X-Received: by 2002:ac8:5a09:0:b0:55c:7769:9a0a with SMTP id d75a77b69052e-5605084cbd0mr49086071cf.5.1797531806933;
        Thu, 17 Dec 2026 10:23:26 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d058sm50795201cf.12.2026.12.17.10.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:23:26 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	andrii@kernel.org,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	kkd@meta.com,
	kernel-team@meta.com,
	martin.lau@kernel.org,
	yonghong.song@linux.dev,
	mason@kernel.org
Subject: Re: [PATCH bpf-next v1 28/36] bpf: Add the arena_type_cast instruction
Date: Thu, 17 Dec 2026 19:23:25 +0100
Message-ID: <20261217182325.195231-6-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <2c9b3adfe39304d2bb83925377843f893b039cdf455f4201ce11209451f0125f@mail.kernel.org>
References: <19bb4211f81d9bf428a8ec2494e52e71fcf800ce.1797527076.git.memxor@gmail.com> <2c9b3adfe39304d2bb83925377843f893b039cdf455f4201ce11209451f0125f@mail.kernel.org>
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

On Thu Dec 17, 2026 at 7:03 PM CET, bot+bpf-ci wrote:
> [...]
> The parse error cannot just be ignored, because a struct with both a kptr and
> a bitfield would then be treated as plain memory.  Would it work to skip the
> byte alignment check for bitfield members in btf_find_field(), since a
> bitfield cannot hold a special field, or to fail the cast only when the
> struct actually has candidate special fields?

Right, the cast to such a struct was rejected. v2 has a patch that makes
btf_find_field() skip a member that starts inside a byte: the BTF checks
allow that only for a bitfield of an integer or an enum, which cannot be
a special field. The other parse errors are still errors. This also
fixes map values and program BTF with such a bitfield next to a special
field. A test casts to a struct with bitfields and no special fields.

> [...]
