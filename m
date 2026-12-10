Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867368;
	b=uQdqpo4jZ7cllos+/Inh/idPkqh8AFJQwCZuggbl88brN59Qi02cGBlj4CiL9B7fDBOw
	 o0finFNnYI2kt8ZPaVhmJ0Jpwpb26NeHniv/Rypqgme80Hup14xHzIEZAJ582ZEjr+KLG
	 JWu23/S20Ombj/0vIOEP84+sfuh5chUG2/raEafwoS/VoL1xFgIUPrJls3rH7UBZv3J5j
	 3vQUeiI6ZZ2sPHTg6kDRSJOJQyIp3hB1g6N4801u6b2CAb+HEvhIaDHtNoaB4B7bLez1p
	 ANwZ/sO6RKgUoobGn4jg8FKozN/g1XcLr6P22uLz3JBNyBGmcp4Gb4s6bRjT8N9vQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Y3EiOybXrPjJiND1QNwJiCtKEQgw0xnOz9isJ5HKc5M=;
	b=bYLP4YDifkPP5ibixwJQBom/ffsHieZyg5InhDpt0G6mDN5TMomFuzZAPE9QR7zo5zEu
	 zHx1/Tym3HIxYfy3dVKO3Gdcifmi87Dbd0s7G2uQ7+xHMUcDYEjdAmQ82mphYtkGlLEs6
	 VNS5Do9V6btUm5csfGfFfZWn95UrEDKyrBR3T9cf7Unv85bt7YgCCpi+sUDxyW3D9wpg7
	 WBzOUCwLpAJs4HDVC3m17Vp1Yp6s0kzWrVou8fNPsz1wfgF8sARbR+xxxSUxF4FKesnN1
	 CkUHd7gX31awl9iyrhxyO8dxoZw++vUj+tJ1vuam7y9duOiPOqiS8pDxJLyamaMKHGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2RM9bjn;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C782606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 01:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C782606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2RM9bjn
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923c287b30eso30747186d6.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 17:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867367; x=1797472167; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3EiOybXrPjJiND1QNwJiCtKEQgw0xnOz9isJ5HKc5M=;
        b=U2RM9bjnZLI2Zi7IM9ot+o4nq/y5R94VOIfF8LQEM/scXUoiHn55EL1woKiB74wQE/
         l97lo9KbuuUhe7v9rBn18b7P+VNFYQ1Xwr7pojSZRWOu1F6ecZPxd6ZYlEludtxzBI/b
         rGyLZf7Eur9/jGukktdEdJ6j5ibHerUndHsSMq0H6pZSrcuz4wNJ8hFWc/ZcQ8hP2ov2
         EsAUwJB4ksn3HVYaI1LU5NOhwBVaiTwUNfRO5YxOtRDaR+g+4EYgMiylQq+WzdiPA1L8
         XgGtfEcJk/km+TO1LwJcW/tt/rxbkha+0f/LXquI/YcQX+B6KKq3pqORd8hogy+BjGoz
         8+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867367; x=1797472167;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3EiOybXrPjJiND1QNwJiCtKEQgw0xnOz9isJ5HKc5M=;
        b=bBqfgog3BzUYKRtQKLGdump6fz+IyGAt6wcBIye5p3WiGyexx95YqoyG8hYG8pBlQL
         YFqHQj1mZZspvvGo/gpoP0dN+nbLMc6CVrVhy4oDVa37bSaDcrfYne+sWJGiMS7XMHlP
         XtzKx8KGPjzQiagBB6+HE0L+yHuFLq+Fuuud4A+452AoL/YRWxpsHBNFVw9vhvqlu1q5
         cW0NF65jCVMFMAp6SftPGlTYwMUEgunh7+qrm7SDwjpoNTFQA49WrFkln+jWK/y9OSbY
         z+88HUIVAQnZ+Xg5uYZ6QVh3K+vHKcAmd/qO43PReF8bTbbHH2EfBO9che+9xiqPgHtX
         Mm4w==
X-Forwarded-Encrypted: i=1; AL+hErEeKTzneLRtzo9ZsuleQYfEXcEXbPdSNa8OcCQeV8S0ULw7j3plzOBsTmOyLcDkhm5gblY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgqXLmuUCF5VhwDQ9fvDnG1v/7bEQ7TTHk6s5xeiNLzGvp242M
	zWNqEwUrSXg9nUhUyyjh99SctbQmcRGnKrv/p+3Xn5I22GUJq6x4rlR7OAOv7hFjw0KivBv2Cp3
	NbBq0CkTFrw==
X-Received: from qvob17.prod.google.com ([2002:a0c:e891:0:b0:921:d7e9:de10])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5295:b0:921:332b:a4e9
 with SMTP id 6a1803df08f44-923c3707d68mr76511366d6.37.1796867366943; Wed, 09
 Dec 2026 17:49:26 -0800 (PST)
Date: Wed, 09 Dec 2026 20:49:26 -0500
In-Reply-To: <20261202002317.3140591-1-antonio@mandelbit.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202002317.3140591-1-antonio@mandelbit.com>
Message-ID: <willemb.1696b1dceaabe@google.com>
Subject: Re: [PATCH net v7 0/7] igb: fix runtime PM resume issues
From: Willem de Bruijn <willemb@google.com>
To: Antonio Quartulli <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Janis Edvarts Lacis <janislacis06@gmail.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Joe Damato <joe@dama.to>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Sven Auhagen <sven.auhagen@voleatech.de>, netdev@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Antonio Quartulli wrote:
> igb can be runtime suspended when the link goes down (with
> power/control set to auto). The suspend can deadlock with an RTNL holder
> resuming the device, e.g. ethtool (patch 1). Resuming calls functions
> that need RTNL without holding it (patches 3 and 5), XDP and XSK changes
> race with a resume or follow a failed one (patch 6), and devices that
> can't signal a wake-up are suspended anyway, so their port stays down
> when the link comes back (patch 7).
> 
> Patch 2 fixes the XSK pool disable path when the device has fewer rings
> than the stack has queues (a single Tx queue with VFs on 82576, or none
> while runtime suspended); patch 4 keeps such queues while they still
> have a zero-copy pool, so that it can still be disabled.
> 
> Tested with the 82576 emulated by QEMU, with test-only hooks to delay a
> runtime suspend, to make the open fail on resume, and to force MSI with
> a single queue on resume. Before/after this version: ethtool during a
> runtime suspend hangs with RTNL held / completes, and the suspend is
> retried; closing a zero-copy AF_XDP socket after a failed resume hangs
> in napi_disable() with RTNL held / completes, then removing the XDP
> program works. The runtime suspend tests ran without patch 7, as QEMU's
> 82576 can't signal PME. Not tested: real hardware and PME wake-up, a
> real system sleep, PCI error recovery. Not run under KASAN.
> 
> Pre-existing issues left for a follow-up: in the XSK queue disable and
> enable paths the Tx NAPI isn't stopped when Rx and Tx don't share a
> vector, a failed buffer reallocation leaves the queue half torn down, Rx
> wakeups fail on a queue without a Tx ring, and the XSK state isn't
> handled during PCI error recovery; a failed igb_open() at the end of
> igb_xdp_setup() leaves the NAPIs disabled; system resume rebuilds the
> rings without RTNL; and an XDP program is checked against the buffer
> size of rings that haven't been configured yet. igc has the same resume
> issues (see the notes) and also takes RTNL when runtime suspending; its
> fixes will be sent separately.
> 
> Changes in v7:
> - patch 6: only update the software state on a detached device, and only
>   check the Rx buffer size when adding or replacing an XDP program, as
>   removing one failed after a resume with the interface down (Sashiko)
> - patch 7: comments (Sashiko)
> 
> Changes in v6:
> - new patch 1: don't wait for RTNL when runtime suspending (Sashiko)
> - patch 2: the message and comment name the runtime suspended case
>   (Sashiko)
> - patch 3: the work item resumes the device first (Sashiko)
> - patch 4: only zero-copy pools keep a queue (Sashiko)
> - patch 5: don't cancel the work item in __igb_shutdown() anymore
> - patch 6: handle a failed resume (Sashiko)
> - added Janis's Reviewed-by to the unchanged patches 2 and 7
> 
> Changes in v5:
> - new patch 3: keep the stack's Rx queues that still have an XSK pool
>   (Janis)
> - patch 4: cancel the work item before a suspend (Sashiko)
> - new patch 5: resume the device before changing XDP or XSK settings
>   (Sashiko)
> - patch 6: check pci_dev_run_wake() when scheduling the suspend
>   (Sashiko)
> 
> Changes in v4:
> - patch 1: also handle queues with an Rx but no Tx ring, as with VFs:
>   tear down the Rx ring and skip only the Tx part (Sashiko); subject
>   changed from "don't disable rings ..." to "don't touch rings ..."
> 
> Changes in v3:
> - new patch 1
> - patch 2: set the real queue counts on system sleep resume and from a
>   work item on runtime resume, and drop packets for queues the device
>   doesn't have until then (Janis, Sashiko)
> - patch 3 (now 4): link the NAPIs from the same work item
> 
> Changes in v2:
> - patch 2 (v2 patch 1): keep setting the queue counts in __igb_open(),
>   only skipping them on resume (Sashiko)
> - mention the tested hardware in the commit messages
> 
> v6: https://lore.kernel.org/netdev/20261130213740.3323814-1-antonio@mandelbit.com/
> v5: https://lore.kernel.org/netdev/20261124235723.1135808-1-antonio@mandelbit.com/
> v4: https://lore.kernel.org/netdev/20261120210134.133238-1-antonio@mandelbit.com/
> v3: https://lore.kernel.org/netdev/20261119140412.163202-1-antonio@mandelbit.com/
> v2: https://lore.kernel.org/netdev/20261116153041.3002666-1-antonio@mandelbit.com/
> v1: https://lore.kernel.org/netdev/20261113105835.3821433-1-antonio@mandelbit.com/
> 
> Antonio Quartulli (7):
>   igb: don't wait for RTNL when runtime suspending
>   igb: don't touch rings that don't exist when disabling an XSK pool
>   igb: fix RTNL assertion when resuming from runtime suspend
>   igb: keep the stack's Rx queues that still have an XSK pool
>   igb: link queues to NAPIs under RTNL after runtime resume
>   igb: resume the device before changing XDP or XSK settings
>   igb: only allow runtime PM if the device can wake up
> 
>  drivers/net/ethernet/intel/igb/igb.h      |   2 +
>  drivers/net/ethernet/intel/igb/igb_main.c | 185 ++++++++++++++++++----
>  drivers/net/ethernet/intel/igb/igb_xsk.c  |  42 +++--
>  3 files changed, 187 insertions(+), 42 deletions(-)
> 
> -- 
> 2.56.1
> 

Please review the sashiko findings.

Also conflicts, so needs to be respun anyway.

pw-bot: cr

