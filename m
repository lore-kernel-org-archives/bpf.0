Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826741;
	b=LcmN/doQRbAJZYo+TynNvVutDxuO8hYkugRrZzJog/XM30lM/EqpaR8zfT1JN2+c0fno
	 vTEFFwBD+6r+PCrbBbVIO6/Y8gAoeB8iqmPpQTyrFwlKhO3OLIttI1lvVRgOm0yW9eIiK
	 o8ap233amPeOEqI2xkWZ4M4ToOmpxtDLMCHS9d5KCtivevm3TOFcx7bAUa2GihqHRT687
	 5Tbk1RBd0yzyDTiHpVoW2rEN5/AUkw2JoHROsKt2kABgYf4ukeVGPRH7VElaxjRzZS//l
	 Z6E0ceesLSa1Oosy0TwqWNX28DsSraQBogPnlMgmHhwh6G8nsjsC8AWI17LollI+ihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826741;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=lyXaAzr3gkHF6LUr40XjsliYBRwnfpd+44sEhiS433Y=;
	b=U0uscDeQhmlwwyr8+lFch5KN3sdPBJaUxLS5fzBO/Ti7pBqKw06x3kp1HqqyHiUDK18p
	 maLh9Fa5BvTaj50ByMAc5NbWuDeJW+dp/Na6/+BMbG9wpMOYt2R/b+91jVa7qUcgZPvxq
	 rLzC31anz8+OlNjBvmkH9aDV988XdiPnAbjranDjASb44+zM41yGJ+kkLW8h6jdukk1It
	 2cnHFJaHhi3T8L3LcWl36MiCnVB3TxtUue/Rb6mM9eWnBK+oOGYDfBSTPZ8cgdhUOUZ4Z
	 UyN8l75mJvQ1NX4G7Ky68RYe7uWotT6AHF8qTfHDPdbNdkZ/e2PVRN36TAeMsjygwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NY2xJfYt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5FE606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 14:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NY2xJfYt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lyXaAzr3gkHF6LUr40XjsliYBRwnfpd+44sEhiS433Y=;
	b=NY2xJfYtOcbh1Opt9rxOvWJb5qRsB80ryIwh3097aRx+2BIC7RJvklv5/8BdPEWT24uzTS
	BmJa/WjPt+ah+aKsXGX2GWtbViCH+Fokx9wSRBNq4DvhEOvdL91JMEj8FKt0/bGBcmU1TI
	l8owIy0nmYZKBJgW+ArguK5hXP+kRjw=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-13-p-QXKUq4MeaVObPvjWImZA-1; Wed,
 9 Dec 2026 14:32:15 +0000
X-MC-Unique: p-QXKUq4MeaVObPvjWImZA-1
X-Mimecast-MFC-AGG-ID: p-QXKUq4MeaVObPvjWImZA_1796826730
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C721318FDFED;
	Wed,  9 Dec 2026 14:32:09 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EC6FA1956064;
	Wed,  9 Dec 2026 14:32:02 +0000 (UTC)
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
Subject: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core or global reset
Date: Wed,  9 Dec 2026 15:31:41 +0100
Message-ID: <20261209143152.1367868-2-poros@redhat.com>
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

A CORER, GLOBR or EMPR reloads the DDP package in ice_rebuild() and
ice_init_pkg_hints() clears hw->tnl, so every offloaded VXLAN and GENEVE
port is gone from both the boost TCAM and the driver table. The
udp_tunnel_nic core is never told about it and still considers the ports
programmed, so the Rx tunnel offloads silently stop working after the
reset. With VXLAN port 4789 offloaded, 64 flows that differ only in the
inner headers are spread over all six Rx queues of the test port by
RSS, after a CORER they all land in a single queue, the same as without
the port. Removing the port later trips the WARN_ON() in
ice_destroy_tunnel() because its table entry is no longer valid:

  WARNING: ice_flex_pipe.c:524 at ice_udp_tunnel_unset_port+0x56/0x280 [ice]
  ice 0000:04:00.3 enp4s0f3np3: Error removing UDP tunnel - -5
  ice 0000:04:00.3 enp4s0f3np3: UDP tunnel port sync failed port 4789 type vxlan: -5

Call udp_tunnel_nic_reset_ntf() once the main VSI is rebuilt so the core
programs the ports again. A PF reset keeps the package and the table, so
it is left alone, and so is a PF that fell back to Safe Mode because the
package reload failed.

Take rtnl_lock around the call, as i40e_rebuild() does. It keeps the
udp_tunnel_nic state of the netdev from being freed by a concurrent
unregistration, and kernels before commit 1ead7501094c ("udp_tunnel:
remove rtnl_lock dependency") need it for the port table as well.
The netdev is looked up only once RTNL is held, because it can be
unregistered and released while the rebuild waits for the lock.

i40e fixed the same problem in commit 1f190d936948 ("i40e: Reprogram
port offloads after reset").

Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads")
Signed-off-by: Petr Oros <poros@redhat.com>
---
v3:
- take rtnl_lock around udp_tunnel_nic_reset_ntf(). It protects the
  udp_tunnel_nic state against a concurrent unregistration of the
  netdev, and kernels before commit 1ead7501094c ("udp_tunnel: remove
  rtnl_lock dependency") require it
- look the netdev up only once RTNL is held, it can be unregistered
  and released while the rebuild waits for the lock
- skip the replay when the PF is in Safe Mode
- commit message updated to match
- dropped the Tested-by and Reviewed-by tags because the code changed

v2: https://lore.kernel.org/all/20261207102028.1027184-2-poros@redhat.com/
v1: https://lore.kernel.org/all/20261002130752.2597259-2-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_main.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 9644b25e793557..536251abb84e05 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 	if (vsi && vsi->netdev)
 		netif_device_attach(vsi->netdev);
 
+	if (vsi && reset_type != ICE_RESET_PFR && !ice_is_safe_mode(pf)) {
+		struct net_device *netdev;
+
+		/* The netdev can be unregistered while this waits for RTNL,
+		 * so look it up only once the lock is held.
+		 */
+		rtnl_lock();
+		netdev = vsi->netdev;
+		if (netdev)
+			udp_tunnel_nic_reset_ntf(netdev);
+		rtnl_unlock();
+	}
+
 	ice_update_pf_netdev_link(pf);
 
 	/* tell the firmware we are up */
-- 
2.56.1

