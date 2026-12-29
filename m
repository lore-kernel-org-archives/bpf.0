Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798578515;
	b=5TWLO0jU6j4XjamU1VPcgd53ocAopVXjz1tXZN/x8+FEzVLz7VYl8r/c/gLCOsDfT/8s
	 8eteXfE4GKbtMv7egiVFaETUPjqNBN1hGF1alCEAOL/ZMZgqIM1PPU99e/+ptJG8sIVND
	 vNwIbk22Sfr118dOgu7w4UFKljyLT7StXkIXUaWudyCJDbxHERuTKajAgxL7x5i03LmIp
	 i+nm1f5qFGqZtyFr7aacfh/D/58G3Uc1osZyNHU+VUhEOZFWxUTa+SW3nQbCzvjnnRAfp
	 Rh2E96njmv3o63EbMXL2KEymLRYYIKOXkQx0CbGJyO1qL/+LCcfc/ZR4+IfE2uA+1Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C8ZbFSkpZtHvjBduivkTnKBO6Fe9W39+3sNQrCGE+60=;
	b=W+xBo9Sm+1QdqLIodB/8C+nqb/8lXvWu+KohrVSZkW66het2RRmdKB8QtAC8lZoiOqev
	 ntpo1qW8jvjZS/2wdaHfc0wB3AuTg7dPjBCsQkSYsv6XkOds4uptyPaHK3HqQkMMWqfaH
	 hLn5NZ9RkOm5XBpC0D1pl6vaYKjreTZR4SaK2GT8T13Qf9GlN03wQwQnf0OfaJ9hzcJEF
	 kpiF7FZkUYwz7o0CB+KoJxwkjYUa7Rh13AuQCTCv6t/qRWp8vt/NsD91iU7I2+9Q3I6fB
	 YA4GdIMbXzqaCVjbfax8YuR7SSMZiui6sDTjoWxC4we3DhumFNtCfcxiAOJMVUOIlgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WetzQdBs;
	arc=fail smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31690606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 21:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31690606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WetzQdBs
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8f7e93005so56860007b3.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 13:08:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798578514; cv=none;
        d=google.com; s=arc-20260327;
        b=o+jreeVnjj/mio5u/PgxYuZ7MvXU4CEd2Jb+L/dxMSxYVfRmnS+/Ri8q2XnnZKrLYi
         KZeZUQxAMKQM+WUyKKPAgrPDTGenZkPl7QdKM81k3Rabv96XsnUYAi9JMd1yhaBUbnOO
         moCg86WMfGjzNDkQy1xOf4h2IqzhVUw25gFyhvN4SWYrf/jwBgspShcl/LxgJto9255k
         s42o3kNUAnE17Yh7HiwXAYbFnl24K8lDHVd2+pdNWQFEFbLpdRBVDSEBNQpXe4Oa93IM
         6ghasJMzF0tWXAdECNX/dHIALiPprC9bSWyB2CoYkibC+CpgslzPVHx5N+6lI1xCIVZ6
         uCiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C8ZbFSkpZtHvjBduivkTnKBO6Fe9W39+3sNQrCGE+60=;
        fh=LxDKILfg9FOfN8qu/bFDbDQB0XzA7S23RF0qcgYb1xs=;
        b=f8laLRXOrmiUtepRsDtr3Wf6CYpZo6d/KpQg9CMHnnnn8+obyKXIE8PAeqXtOuFw4L
         ObUL5xlGuPMsNq6RehP0hAhFuJxFAbK2mX3VbLp2tyB9QWT8VbJadFjv7a/jjeAfs6Nc
         7vXirpjHOgCyAZYvQJ8MzZJt8aUckp0KAKFmhj4E6uokGsc1Z+crfnygAonmMjOJIxTq
         dJNmoJwRGVz/nglWXhgHySPEiOQ5DxsFj12bNdBlbvqm4VYH6/fdrX5/KeTyT6ufnkds
         ggpg192zh8JvVb7zQ156ILssp09RKF4quPZxybwIBCauhrUHcIhdrfhkjXlCNcswaxop
         DLkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798578514; x=1799183314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C8ZbFSkpZtHvjBduivkTnKBO6Fe9W39+3sNQrCGE+60=;
        b=WetzQdBsc8JhUt/dE/zP9xplMcoZkS5hhrv0s4IVTKuMAyaiCG8k93GUHg4pmi2Xkv
         byauSjWE1fEMxBq6fKHrv7/0bf0bA6bcA8Ej4ZMwYowKR2Auf78yEhp1kx2Lq0qiz1fF
         a/SVflHZUDjkTofBGmMfZmraGKNfh+eV9MX0ZfFWV8AnhyzwagwfmRREwwCty2ILlylN
         6nNfKafMxbUltkt0l3/18ecL4v9tHDWb4dvS6JyN2+q6TJ5K3nWukM0Ke7AOTavFwYRo
         yf8TPNzebRU3dtcDKrXg5KA1hNaJNjMxSMR6s0TeYvj+W1NJaOJfc83GFtSIPxAnjnDq
         Lmmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578514; x=1799183314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C8ZbFSkpZtHvjBduivkTnKBO6Fe9W39+3sNQrCGE+60=;
        b=YL1wD03BQMus5oG8oeLvodhYN1umb0wKP7YGIE2ftG2gwUp3Nh8MwDimZH18GpLu+O
         cfpMC90VC0FddTo8c3t3vtL3kIUd1f3YYd0JlrqcbxagSqrxTvWJju6b1qL53dYgG+LL
         Y0rAkw93BexlhUlvJvPwM7j8RKIYsRqycia8DYr8SSYkapCNw7gYzNoOq9sVaPYyoU9Y
         JdQS8COPa6zzbzMjaQIJPNa98cKpK5ZWi36oYBXQn9S9U9yvomgRYbEG9udEta6tfRvs
         e2Wc9cWjuJc3gfAL6j20SAV7DSdkXIDCV/WVvCENBgV1gXhq0Eob7xYj2shaf3eShOnz
         5UdQ==
X-Forwarded-Encrypted: i=1; AL+hErFKkz0dQg/7kmFzQRtT/8nK9WRAftz0vyZGJ2LeT5JT337ueadkOsr0MUyp4gPqf0XHIPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0ky2iGyx7R+sqiRRRrpBS/rE/q9q3Unbz2FaSzVod7bGLjoFj
	P5OeCNSL0DcCpRf1Szinhb+wkSCnEY4Z5/X0CVGYivSFV1e11n3sJgrt4BT3S1VTLU2I2H/Et5T
	c0J3K7mZWZD2mVtzPi7ThJGS//HXhJe2O+S5G/ClB
X-Gm-Gg: AZFdTZeImlcRzO2wBZmHb8APmSDZw1z91kLnXRTos1c3KGCRx1vFWx+TseIPP80W9Jr
	BzpRs6mmzm5o/bBxq1/aGsC5Yu+VW77jrkzO6kfDE5a2MWCtTm92eXBOvhVGaBU0PFrn3wJhf9b
	OGoh5e9atJiMr7oLsMjRzftuupzFlsGOJA5vs2cmcb50AMHvpdaLkHb7fogtjaBUjsWNH0rorCY
	yagjCQNZ1qw8vkf5Fv+QvJ/Ae2iw5t1FATZlfH7Bwta0Q4JeoMre6Ebf6SmbXKk/dUEW8/GjNLL
	8q86SBfUR6XeQtxZJ4omd/rUUi7/fAgdjUgrn8+m/91newakOsGjlMvEMv8L5YDpd8YRwyfF5Mu
	gthMMP4XJBwXva+9rBT4vWaXJM8pr3uwgC+dMsBfSA09rR8F/91AEoKIxQYB48cnbMnlJGUKQu2
	nsqW7msyrI4hlxSxVjkpJCN3Xg8tUit/t+Dt6vN4jGwVxjSVVDEr2dfL42FvKfhwENSOtvYdYMq
	XP0byW9BkMsGMFyIbtvzC4/U+2lGZ11gFjgHyLGQTMG7f18OY40HYmTi0bP19HC+sXu+p2ZOOBn
	1ogYWxQH3cvIMjX2reH1biTVfISU3WfvRj1gZ7XYzELDLLl2/tMMF0kczx4NEaIJ0uL7ADq3o1v
	YBUW2Fcxmqdgj3/NHUFk=
X-Received: by 2002:a05:690c:f05:b0:8b9:74eb:6b2f with SMTP id
 00721157ae682-8b974eb6e3emr17378397b3.51.1798578513984; Tue, 29 Dec 2026
 13:08:33 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218102241.3268842-1-julius@bairaktaris.de> <179857740754.3055600.1532059384588519377.git-patchwork-notify@kernel.org>
In-Reply-To: <179857740754.3055600.1532059384588519377.git-patchwork-notify@kernel.org>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Tue, 29 Dec 2026 22:07:55 +0100
X-Gm-Features: Aa3M54qF5ZGxs3x-0x2_qZF7f_xIt2JQTaWyggYnCnk7DuEhzfFzI8ONUu5a1l0
Message-ID: <CAC1t37JZ1JbH5vb7nwW7EBMNDsyZHmrHb5DQ6r+zPm_Qw3TNXg@mail.gmail.com>
Subject: Re: [PATCH net-next v8 0/3] net: keep the TCP fixed-ID flags on the
 header they describe
To: willemb@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	alexei.starovoitov@gmail.com, ast@kernel.org, daniel@iogearbox.net, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Willem,

thanks for applying this. The Sashiko reviews of v8 found regressions
that I had fixed for a v9 and held back while net-next is closed.

Two put wrong IDs on the wire:
- geneve with GRO hints: the nested IPv4 header of a decapsulated TCP
packet repeats its ID also when DF is clear.
- bpf_skb_adjust_room() with BPF_ADJ_ROOM_NET: when the program keeps the
old header in front, the fixed-ID flag applies to the new header behind
it.

The others only cost time: a second expansion of the head in
xfrm_output() for a device with needed_tailroom, and software
segmentation of some packets that the device could segment.

I will send fixes on top of net. No revert is needed.

Julius
