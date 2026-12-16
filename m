Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449312;
	b=Cp+riqz3pcyM21vSRZOaBV+ou1OBxa09izknO2KQOvq4LR0am+wTk68EtWi2aob17oNi
	 y6ggRpdZe9ODQ3DvYo93rsRmfjiATWFzDPvdBzN2MlQpHTWjz83KBU4UUKS5Mzb9an+55
	 S0XqXunmyDh2KcydCgFDTyc8aXiUKopguViKYLxfOWQ+HShuiiih043V7zdzozCCpdVZY
	 hk8mpVlIQ9rposBUW2OPm5rU5CHwfkxXCJm2H1DDcOVXoBNNYNOcgJkhqVs/cySmc246Q
	 wCo+0WxHiunHAxlXs9wYSHHxHRfZIm90+iOFDSHiWPYwzfh4QsNRpp1iGGICYSjwzRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Subject:From:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=86YZiuKjqc0Bamwhy7SBfAQ/AXGa50hoNXI3cd3Jc2k=;
	b=NMPLNWfIJwkygdSLpvA5U49NUi3aNxxo1iAIDnMM8UHuC2LH+hsAEQh/xvScXz8t51Iw
	 nZgtGg618Q2RE4fiYImXVBv7vUIY4bTjxaS8kzzG1zkZSWL9ZZ/FwZJ+0jWt0X7ReeUPs
	 S98S/27vf+QOV2iEBTstgJp+IZ2si96BYsTkrbpBv3CaE1TOk2s/zjEgoDmUvI0spFEgH
	 eEI5ic4hv911Bk+iNnF2cdG7xB9SO0/wZuOjz9f3ZLzoqd1m1DbzjlY+Z9Uhhm0ekVzU3
	 4yMHzWPh4RMfiOJphOoscKqeB5KtVbtmESVKi+zHymXZutRivpYw9XYKTdWfaglYTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXmxk8+b;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA85F606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA85F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXmxk8+b
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9a1861ba29dso286132241.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797449310; x=1798054110; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=86YZiuKjqc0Bamwhy7SBfAQ/AXGa50hoNXI3cd3Jc2k=;
        b=YXmxk8+b60k9gZ2U6qI8dGxw8s0ZXxVKQ2+2JX+pvBE/nseRcmqNb0Fal1E8zk6CWu
         WLPNxkXpQUE9XS/qJbv0d9rb9vC+svyhsLTOqcwqsdsyddpaAwlDKGqnW7BlKwU5iN31
         sQJ1qWDuJAe8dYuB72Tcr6x6kVlziQgcr85QZAtRGXT9OKh7OKonXqI4RLYB110dR7NE
         h9H/GyIEKvN1XlWLXP+ABGPzQOqb4Dpn0v2mpyLYNvOtZ5UzwUGRH3wGLY5Wb1gieXrO
         XkDwx5EQOEhU8611+ITMx0d96nYxcuf7ZhtSOi0dNNREX/5Xt1MTjtOOgt5GIPQDDM6I
         lbiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449310; x=1798054110;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:to:message-id:date:content-type:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=86YZiuKjqc0Bamwhy7SBfAQ/AXGa50hoNXI3cd3Jc2k=;
        b=DlZJBD5YiYN3TV8Cx+scTuNIqDZfFc86nDqgwJGAfBq89s7zO46VDJv/apMyuhC18/
         bU8LZUfA/6NOeLuZZYINuSg1M82y/y5h1kO1po4YpvjjUzs1kjv2pgP28Y0U5qxG+XuE
         Ss2AuYbEGNH01+04oQiIypKrKF/D3ZjTbuh7O2HPa5OyE+89XTwRez5Zqu6VY74GTy1M
         4g3k7N9zIvKnEAc76tHujuYZIvDluRQM5Iqysax/ooNoSVRBUML/NCXlYpL5Tg1o1A5N
         SGECz9V27aj9OgjP7IZCQfJ0/Ap19Rlk9ArOCvLOYhckWlPuzYeX/Fqni3VJgaVpTEWh
         u2PA==
X-Forwarded-Encrypted: i=1; AL+hErGULF9LRlCub42ayqdu8agZ5EfubzW0UrgTnx2BZ9SadrswXZ0chHZv1hHB9uV332Y7kcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaZPLVlebCBaOI5Y9Azre2czwn7L5+eC91zp2iOpWmSHLLK247
	RF4yqPhqwpQp0MtVOyCBBGrLbgPCVcJ1/4WwHgVMcY6ut/0I/ePaGSA6
X-Gm-Gg: AZFdTZc/y04kvcW/5EY/DOtg0A2n2XPplN2CAvUBE9iIQkOEHr1wNvJ31xZA1y33iZw
	70KJUCOYNmNziG7mHiiTRLINSrJh337AIIG13uZcx56nG2tbtbfw5bn0Pibsrhojd80WAQhR108
	94re4P9zFcT8kUeGsQedTeLQjWjb3aEsBA9yfZtqTVVx8Xpp0AIwrFI/8WfqB9mWfN9koY9ucFL
	gpj9Lb+7LDOFwfFSPYPAWpZdK9iHjAXCULIJv0keYLQmHHz72O/Hg63YbZPMncVgSea6DqpXYlq
	0HZs/im/5hrtc7XVSYlbyFXsmCyexLg1XVxANvB5ecG4n7cx/jo8dAvi6qApwphcQ8339PQf4DU
	Ng52cEx7nALkA0MkoJYFxsxI9f4y6oupkS8wORFVxc5K2/VLa2kQboCV+490UBxn77x0pyt9VaC
	CWG13zAxczcF7JxiiAf/9R7sWQY4x0MO9MD74AIN/ZqAf5hgeflyt6ZSvy51N/sk8dGwdqMigZy
	PPTfFx7nrDCeeDy15AXEPOj2cWenxZzxAz3HPhvfW5tOp0bjxA8rNZazcQpw411aPZrDgfEGleQ
	1DdSa23dPZeAPVZ8HDHdkArIvBULZZEuqNnIUjMBqSvLQviuN3mXqeQNIyJ3dn5OqQP8+fqQGPt
	Z5MdINdPlA2Stgz0qufDjelUpWyUZ2RDueQRF2n768I35h6V3ixpO3CZ6XDeP7aHKYEe3GwUBsk
	yz
X-Received: by 2002:a05:6102:3c92:b0:7c2:b741:2391 with SMTP id ada2fe7eead31-7dd5fbcfa24mr419558137.30.1797449310177;
        Wed, 16 Dec 2026 11:28:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a187bb1492sm626704241.5.2026.12.16.11.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:28:29 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:28:28 -0800
Message-Id: <DNMELOSX4XEP.33I9I7NH716BD@gmail.com>
To: "Graeme Smecher" <gsmecher@t0.technology>, <bpf@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf 0/9] xdp: fix truncation and leaks when copying XSK
 zero-copy buffs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

On Wed, Dec 16, 2026 at 10:56 AM Graeme Smecher <gsmecher@t0.technology> wrote:
> xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into new pages.
> The copy drops any frags, truncating multi-buffer packets (patch 9), and
> is leaked if it can't be queued (patches 1, 2 and 4-8).

xdp and driver fixes go via net tree.
Maciej already posted a fix for the redirect leak of patch 1 there:
https://lore.kernel.org/all/20261204193929.1168874-3-maciej.fijalkowski@intel.com/

> The i40e patches (2 and 3) should not land after patch 9. i40e is the only
> one of these drivers with zero-copy multi-buffer Rx, so patch 9 makes its
> XDP_TX send multi-buffer frames, which its AF_XDP Tx cleanup doesn't
> handle (patch 3). The other driver patches are independent. Any of them
> can go through other trees if preferred.

A redirect sends such frames to ixgbe too. See my reply to patch 3.

Patch 9 also has to wait for the fix of the redirect leak.
Once the copy has frags, __xdp_enqueue() starts to fail here:

  if (unlikely(!(dev->xdp_features & NETDEV_XDP_ACT_NDO_XMIT_SG) &&
               xdp_frame_has_frags(xdpf)))
          return -EOPNOTSUPP;

Without that fix every such packet leaks all its pages.

> icssg has the same XDP_TX leak, but is not fixed here. Its zero-copy
> XDP_TX also looks broken: emac_xmit_xdp_frame() calls
> page_pool_get_dma_addr() on the copy, which is not a page_pool page.

It is broken. David Carlier's patch fixes the DMA address, not the leak:
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

Pls drop patch 1.
Pls resend patches 2-8 plus the ixgbe and ice fixes as [PATCH net v2].
The ice fix is in my reply to patch 9.
Pls resend patch 9 alone for net after these and Maciej's patch land.
Cc xsk and driver maintainers.

pw-bot: cr
