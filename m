Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826730;
	b=gDKbTFQlajt4VzI9wa9JtaRUXMEWUiXrepd5XMHH11jSikDNu5+ppBNNp0xcPebsqXhr
	 lpyX0GMp4/nVpf2ch7hLKfTaBcsvtk6S9KfAa6gA5X0krN2UcixTrvMk5ggiJZwJPkrp1
	 1CYRgaX9t7PpI3CahxoCKo2b51Dnw7TJeDVz+bHHWRnIlDtfpGHtzjHeR0OgMOmNFwkBR
	 /ewZM9qJPfmCIyXzJ9/sJ4VJgpShj8TDRJKjjbsPrQt8MyFaCpzsJQGHMb16acS2hCTzH
	 1ToPc94tfY878Stgu20E/A8q1qfRndNyxnN2bh9ZTWwRY4o7lFjorYZUt9zrxFzxQxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826730;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=uXYkTGcFN1w8bDghad0aMYGWeXdFd43PVcIoTDHccZ8=;
	b=vhtRD7BrnbQ2bGbuJKEYlOMcU036QXaOroDBcoGD0U/oDpY7VaSiojFyv50RwKx0TR3n
	 uKIZVy26aZrEtMj4TIfVt7SQNgf9BLumSuxJVDnG3XkeHxU+hKVmTWTg4GZfVFjYQA5hJ
	 oZ7ZS7bT+bY0wt5vQApi7Q+6Vj3TfWo+mbZEpxLlP0FACq+eyKrSuoyUzBxpRVV+nEv8V
	 YYuhMqfE22VyRNw4NtZSPF2JTkmLQUtpkjZq4uUDlaGlruM9SbodiPm4Tnw0M86zQo5Sz
	 reKbOKXiHvwYxxifGvjhE6z71zMeEy/FJvSRksdKwxZN7GAgUotDePRPbFuz2eLrtsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Jm5Ct/Lm";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AE2606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 14:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jm5Ct/Lm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826730;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uXYkTGcFN1w8bDghad0aMYGWeXdFd43PVcIoTDHccZ8=;
	b=Jm5Ct/Lmg6+mzAm5bVHUGhyZBU1e3d9BY8Z5sRkiugX/+5nogcckzvD+WhKkyCwt1K9Zdb
	+4vOAWlEvBVqPiW0sE/XeAFNncBwiU4nbvydMbaVhmEOMlHyU82/JPYgXRTB0s4O0X37qQ
	Jyo+kDt71fMjjwMOoCUdF1VeCnStNlE=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-210-jYs_PZJgMAOmqAw06X5ugg-1; Wed,
 9 Dec 2026 14:32:06 +0000
X-MC-Unique: jYs_PZJgMAOmqAw06X5ugg-1
X-Mimecast-MFC-AGG-ID: jYs_PZJgMAOmqAw06X5ugg_1796826723
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 94B761851071;
	Wed,  9 Dec 2026 14:32:02 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0548B1956068;
	Wed,  9 Dec 2026 14:31:54 +0000 (UTC)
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
Subject: [PATCH net v3 00/10] ice: port missing i40e fixes
Date: Wed,  9 Dec 2026 15:31:40 +0100
Message-ID: <20261209143152.1367868-1-poros@redhat.com>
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

This series fixes bugs in ice that have been fixed in i40e, some of them
years ago, but are still present in ice. They were found by going
through the i40e history and checking each fix against the current ice
code.

Patches 3, 6 and 8 have no i40e counterpart. They showed up while
verifying the ports and are kept in the series. Patch 3 was found while
testing patch 2. With the IRQ unwind fixed the netdev still could not be
opened again after the failed ndo_open, so patch 2 alone does not make
that error path recoverable. Patch 6 was found while building a
reproducer for the i40e MAC filter overflow fixes. Those are not part of
this series, because a full switch table on E810 leaves no room for the
promiscuous rule either. Patch 8 was found while checking the i40e PF
reset fixes. It is an ice regression of the poll loop timeout check,
which i40e does correctly.

Every patch was checked on E810 before and after the change. Patches 1,
4, 5 and 6 have plain reproducers, which show UDP tunnel offload lost
after CORER, an always empty default XPS map, VF tx_dropped stuck at
zero and multicast filters silently not programmed. Patches 2, 3, 8, 9
and 10 need conditions the test box does not hit on its own (a failing
request_irq, a hung PFR, a WoL capable port, counters past 2^32) and
were verified with fault injection. Patch 7 was verified by filling the
switch table, with debug prints for the failure analysis.

An LLM was used to go through the i40e history, to write the
reproducers and fault injection hooks and to draft the patches and
changelogs. All of it was reviewed, and every fix was tested on E810 as
described above.

Resending directly to netdev. The series went through review on
intel-wired-lan and collected tags, but was never picked up.

Changes since v2:
- patch 1 takes rtnl_lock around udp_tunnel_nic_reset_ntf() and skips
  the replay in Safe Mode, both came out of the Sashiko reviews of v2.
  It looks the netdev up only once RTNL is held, since the netdev can
  go away while the rebuild waits for the lock. Its commit message no
  longer says that rtnl_lock is not needed
- patch 1 changed code, so it does not carry the Reviewed-by and
  Tested-by tags it had in v2
- patch 3 uses a different name for the new error label, as Przemek
  asked, and carries his Acked-by
- patch 7 says in its commit message that a full send queue returns
  -ENOSPC as well, no code change
- rebased on net, the other patches did not change

The reviews of v2 also point at problems that are there without this
series. They are not addressed here, see my replies in the v2 thread.

Changes since v1:
- repost to netdev, rebased on net, no code change
- patch 7 has a second Fixes tag, for the ice_vsi_sync_fltr() part
- Reviewed-by and Tested-by tags collected in the patches
- Assisted-by tags dropped, the process documentation no longer asks
  for them

Link to v2:
https://lore.kernel.org/all/20261207102028.1027184-1-poros@redhat.com/
Link to v1:
https://lore.kernel.org/all/20261002130752.2597259-1-poros@redhat.com/




Petr Oros (10):
  ice: replay UDP tunnel ports after a core or global reset
  ice: fix IRQ freeing in ice_vsi_req_irq_msix() error path
  ice: stop the LAN Tx queues when ice_vsi_open() fails
  ice: restore the default XPS map after a netdev TC change
  ice: report VF tx_dropped with tx_errors instead of tx_discards
  ice: keep adding MAC filters after one that already exists
  ice: take the switch rule AQ error from the response descriptor
  ice: detect a PF reset that does not complete
  ice: program multicast magic wake before tearing down the main VSI
  ice: fix unsigned stat widths

 drivers/net/ethernet/intel/ice/ice.h        |  8 ++--
 drivers/net/ethernet/intel/ice/ice_common.c |  2 +-
 drivers/net/ethernet/intel/ice/ice_lib.c    |  6 +++
 drivers/net/ethernet/intel/ice/ice_main.c   | 44 +++++++++++++++------
 drivers/net/ethernet/intel/ice/ice_sriov.c  |  2 +-
 drivers/net/ethernet/intel/ice/ice_switch.c | 17 ++++++--
 6 files changed, 58 insertions(+), 21 deletions(-)


base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
-- 
2.56.1

