Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916898;
	b=TYb/0lbT7fAqs84iumH/0sYUXc//OOOj54DRlTZcAiqZEX8seB9G/8lVky2VP2sKhmxj
	 65XSkZXLZV7QJvCimr2YtPhR7qoMMmAz2sGfIpNmzt32Fl81PDG2SuGxNkbcZV+9ye4Lg
	 sAa30ZvPMZkPTpBsk0YQQBcqsR4DwfAtrBeg/UzlcYlyxiyrWR59YBmewdVS9e6oZUA/Y
	 1zFr1NI7Rqz6zUmAsZTsB0SNTO+INKvFfdvvOU56SjAHbgDlnJkrheh7q2sAgaIDygc9P
	 sRV7uEuzJ2A4wGvF1ngO7ieD0+BlCjWuCSL+LNISmQ7Mkmf1rwaMMbznY9BVdt6PUyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916898;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=uoAejYVp54PSgEcXcAtmX3uS4v6eC3HAvlPUzemK5sw=;
	b=EfsPBy8Nf71g+S3dXmG97ekAOFsoV273mo93gCGJSDnKVTqYzRVsEhD6x7WGyFfV/rsW
	 /l3fN4EKYjS5cs0HEFsYdgj6kyd0QG3UsZx4ccoKrqvzVrqefqcjxU6tLjQnwuO4Q78/g
	 xQlTL3YduR38QcGLuuTWROYgiZan2k2uuUvMLajpEULZ2UUKHpcSjDz9go4ta7LD18KT4
	 17YLNm6XNMZ5ThLkBNFX4k7uYHKA+jGEyBGkZNwrEznUwEopA7p60+/KXej4D+7dIYs0R
	 /lrKKDEtx/zxQFYi7ggnN3ntEvf67cS05sHO61hdTGzWZ1GiuxhsfSykn+Dji47bu7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=IM55nOe4;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57196606A31A;
	Thu, 10 Dec 2026 15:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57196606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=IM55nOe4
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jlcG60F04zNlZ0;
	Thu, 10 Dec 2026 16:34:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916894;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uoAejYVp54PSgEcXcAtmX3uS4v6eC3HAvlPUzemK5sw=;
	b=IM55nOe47+7DnwvoFyU44CIeX1TYEzVMxCh6/7HGK+W2tpyre4mlfdgvAnfumQPMNDd+VF
	HNm4I8v4ycao3HEHpbySUdnVRGhF5Qkc4vcZNx1hfmw7VPopyLUx2BApV2ezb9UWtXqZYl
	aVmKmeX4ITNF+mEueLNylWPeUqUPMiCSGmOGV28H0TPDEAARxvpoWOttsw4vCSaUMpQYG9
	rdFIgAQZgBIEg9Y7qhvAO6Oyx/CaWrON5aK+RjJr6b6CsfDvqnrnGzoVicmKGx9BQrY837
	mfdKVrNP1bFn6k4F6s9wKabWK9qR4sb0vkRUN7YruDfjMZziN5jx6zQbxeEokQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Janis Edvarts Lacis <janislacis06@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Joe Damato <joe@dama.to>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sven Auhagen <sven.auhagen@voleatech.de>,
	netdev@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v8 0/6] igb: fix runtime PM resume issues
Date: Thu, 10 Dec 2026 16:34:42 +0100
Message-ID: <20261210153450.1913294-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jlcG60F04zNlZ0

igb can be runtime suspended when the link goes down (with
power/control set to auto). The suspend can deadlock with an RTNL holder
resuming the device, e.g. ethtool (patch 1). Resuming calls functions
that need RTNL without holding it (patch 3), XDP and XSK changes race
with a resume or follow a failed one (patch 5), and devices that can't
signal a wake-up are suspended anyway, so their port stays down when the
link comes back (patch 6).

Patch 2 fixes the XSK pool disable path when the device has fewer rings
than the stack has queues (a single Tx queue with VFs on 82576, or none
while runtime suspended); patch 4 keeps such queues while they still
have a zero-copy pool, so that it can still be disabled.

Tested with the 82576 emulated by QEMU, with test-only hooks to delay a
runtime suspend, to make the open fail on resume, and to force MSI with
a single queue on resume. Without/with this series: ethtool during a
runtime suspend hangs with RTNL held / completes, and the suspend is
retried; closing a zero-copy AF_XDP socket after a failed resume hangs
in napi_disable() with RTNL held / completes, then removing the XDP
program works. The runtime suspend tests ran without patch 6, as QEMU's
82576 can't signal PME. Not tested: real hardware and PME wake-up, a
real system sleep, PCI error recovery. Not run under KASAN.

Pre-existing issues left for a follow-up: in the XSK queue disable and
enable paths the Tx NAPI isn't stopped when Rx and Tx don't share a
vector, a failed buffer reallocation leaves the queue half torn down, Rx
wakeups fail on a queue without a Tx ring, the queue disables aren't
flushed before the buffers are unmapped, and the XSK state isn't handled
during PCI error recovery, where changing the XDP program also opens the
device twice; a failed igb_open() at the end of igb_xdp_setup() leaves
the NAPIs disabled, as does a failed runtime resume for a later system
suspend; system resume rebuilds the rings without RTNL; the MSI-X to MSI
fallback leaves the other hardware queues enabled; and
igb_save_cbs_params() and igb_save_txtime_params() accept a queue index
equal to the number of Tx queues. igc has the same resume issues (see
the notes) and also takes RTNL when runtime suspending; its fixes will
be sent separately.

Changes in v8:
- patch 3: merged with "igb: link queues to NAPIs under RTNL after runtime
  resume", so that no commit keeps one of the two assertions (Sashiko)
- patch 5 (v7 patch 6): only update the software state after a failed
  resume and leave PCI error recovery as it was, as v7 turned its double
  open into an out-of-bounds write; check unconfigured rings against the
  largest buffer they can get (Sashiko)
- new work items at the bottom of struct igb_adapter, comments (Sashiko)

The patch numbers below refer to the series of that version.

Changes in v7:
- patch 6: only update the software state on a detached device, and only
  check the Rx buffer size when adding or replacing an XDP program, as
  removing one failed after a resume with the interface down (Sashiko)
- patch 7: comments (Sashiko)

Changes in v6:
- new patch 1: don't wait for RTNL when runtime suspending (Sashiko)
- patch 2: the message and comment name the runtime suspended case
  (Sashiko)
- patch 3: the work item resumes the device first (Sashiko)
- patch 4: only zero-copy pools keep a queue (Sashiko)
- patch 5: don't cancel the work item in __igb_shutdown() anymore
- patch 6: handle a failed resume (Sashiko)
- added Janis's Reviewed-by to the unchanged patches 2 and 7

Changes in v5:
- new patch 3: keep the stack's Rx queues that still have an XSK pool
  (Janis)
- patch 4: cancel the work item before a suspend (Sashiko)
- new patch 5: resume the device before changing XDP or XSK settings
  (Sashiko)
- patch 6: check pci_dev_run_wake() when scheduling the suspend
  (Sashiko)

Changes in v4:
- patch 1: also handle queues with an Rx but no Tx ring, as with VFs:
  tear down the Rx ring and skip only the Tx part (Sashiko); subject
  changed from "don't disable rings ..." to "don't touch rings ..."

Changes in v3:
- new patch 1
- patch 2: set the real queue counts on system sleep resume and from a
  work item on runtime resume, and drop packets for queues the device
  doesn't have until then (Janis, Sashiko)
- patch 3 (now 4): link the NAPIs from the same work item

Changes in v2:
- patch 2 (v2 patch 1): keep setting the queue counts in __igb_open(),
  only skipping them on resume (Sashiko)
- mention the tested hardware in the commit messages

v7: https://lore.kernel.org/netdev/20261202002317.3140591-1-antonio@mandelbit.com/
v6: https://lore.kernel.org/netdev/20261130213740.3323814-1-antonio@mandelbit.com/
v5: https://lore.kernel.org/netdev/20261124235723.1135808-1-antonio@mandelbit.com/
v4: https://lore.kernel.org/netdev/20261120210134.133238-1-antonio@mandelbit.com/
v3: https://lore.kernel.org/netdev/20261119140412.163202-1-antonio@mandelbit.com/
v2: https://lore.kernel.org/netdev/20261116153041.3002666-1-antonio@mandelbit.com/
v1: https://lore.kernel.org/netdev/20261113105835.3821433-1-antonio@mandelbit.com/

Antonio Quartulli (6):
  igb: don't wait for RTNL when runtime suspending
  igb: don't touch rings that don't exist when disabling an XSK pool
  igb: fix RTNL assertions when resuming from runtime suspend
  igb: keep the stack's Rx queues that still have an XSK pool
  igb: resume the device before changing XDP or XSK settings
  igb: only allow runtime PM if the device can wake up

 drivers/net/ethernet/intel/igb/igb.h      |   3 +
 drivers/net/ethernet/intel/igb/igb_main.c | 210 ++++++++++++++++++----
 drivers/net/ethernet/intel/igb/igb_xsk.c  |  42 +++--
 3 files changed, 210 insertions(+), 45 deletions(-)

-- 
2.56.1

