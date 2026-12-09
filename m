Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826799;
	b=Sznu1A+rDvw8ife7EKeYlGMnIc9gDc1UjgCJpwm8oHodKSJ63loSsBNt7JPYVWYssAfM
	 CdLYCktFvr4b+VU0OSx52eWyJvS9sYEsNdQ0L3R/NAYveSMu58pB/QFkf57eWpoqAzkAF
	 EIJXiadNOuvYa61cQisQGGqiULNUVA8mZkmCGCN3cP4Ae/QCcjbmUR8I9bsQ3q2nPbrw1
	 C0aQwdmz2Q+Evaw+Icr10ulTRHdeQAO77RSwR59BCHWc4FUtg1CQMpDIwmoxo9gbc+/wH
	 nWWhAUc6nV0cMiIeWaNJBp2mX/lf9Q6abLqPNFZ6c1GdVUUIqer38QS/HpRAouChe7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826799;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Ue1/saDuChT6bZt9JrHSplcRqmdG9oHk+477pGQNdK0=;
	b=XutcqD79vewkdJ4qfm2iOBJ4G3NYAW5kbxSCEX2CMPNYBDIwJNMgvZR4eNsckUjRKzJT
	 /QhHGJjfP+QolDEcZvvBHxt5SqxyYwHOIWSMboGfJZOgiAfq8iy0WE9Bq4U2wTkUT6Zcd
	 Y2DOpqByHKqQ6jhVgIEGF75hvdc50L7reDIo84UpFoCKLp+DrPEhdt2oHssfbB9eURhzA
	 TNWh/kcV6Fb1i/KZOfagYqTbXXVR9A7jncIx9VFZYpaONnjfso278Iz6FE/DMq2Z2ZvDI
	 cY/CTMwG5bssySuLKWCxjMmSFYNTAaxEJlxxGm/qXoPd9WE8+AX1kWYF31SGw6LBbNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cuRflcR2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743CE606A330
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 14:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743CE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cuRflcR2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826798;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ue1/saDuChT6bZt9JrHSplcRqmdG9oHk+477pGQNdK0=;
	b=cuRflcR2Dm/Mj7Mz5CS7466LvElKH3DzRXbF//DUgw8jJEZCXFlriv5onrxAa1FWrdwVVO
	/ChfnCJrKEEWesCQtwwQrZiYslyk7C0i0VsFgrhYEyafgFOkPmrVymbG+piLwQ0VsvmF23
	Mey1aigk3SwoubV8xkyIx8I4CGjT1+Q=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-504-Xo0kFVPXP1Wv-kPB2ZBgXQ-1; Wed,
 9 Dec 2026 14:33:12 +0000
X-MC-Unique: Xo0kFVPXP1Wv-kPB2ZBgXQ-1
X-Mimecast-MFC-AGG-ID: Xo0kFVPXP1Wv-kPB2ZBgXQ_1796826782
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 451A1183B4D6;
	Wed,  9 Dec 2026 14:33:02 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C471B1956064;
	Wed,  9 Dec 2026 14:32:55 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Henry Tieman <henry.w.tieman@intel.com>,
	Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Preethi Banala <preethi.banala@intel.com>,
	Kiran Patil <kiran.patil@intel.com>,
	Dan Nowlin <dan.nowlin@intel.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	Ivan Vecera <ivecera@redhat.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v3 08/10] ice: detect a PF reset that does not complete
Date: Wed,  9 Dec 2026 15:31:48 +0100
Message-ID: <20261209143152.1367868-9-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-1-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

ice_pf_reset() polls PFGEN_CTRL.PFSWR for up to
ICE_GLOBAL_CFG_LOCK_TIMEOUT + ICE_PF_RESET_WAIT_COUNT iterations, but
the timeout check after the loop still compares the counter with
ICE_PF_RESET_WAIT_COUNT alone. When the reset never completes the loop
ends with cnt == 5300, the check does not match and the function
returns success with PFSWR still set. A reset that completes just when
the counter reaches ICE_PF_RESET_WAIT_COUNT is reported as a failure
instead.

Check the PFSWR bit read last instead of the loop counter, the same
way i40e_pf_reset() does after its poll loop.

Fixes: c9a12d6d2091 ("ice: Increase timeout after PFR")
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Reviewed-by: Ivan Vecera <ivecera@redhat.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Petr Oros <poros@redhat.com>
---
v3:
- no change

v2: https://lore.kernel.org/all/20261207102028.1027184-9-poros@redhat.com/
v1: https://lore.kernel.org/all/20261002130752.2597259-9-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index 90e01eb49ea210..5ee035407fda8d 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -1289,7 +1289,7 @@ static int ice_pf_reset(struct ice_hw *hw)
 		mdelay(1);
 	}
 
-	if (cnt == ICE_PF_RESET_WAIT_COUNT) {
+	if (reg & PFGEN_CTRL_PFSWR_M) {
 		ice_debug(hw, ICE_DBG_INIT, "PF reset polling failed to complete.\n");
 		return -EIO;
 	}
-- 
2.56.1

