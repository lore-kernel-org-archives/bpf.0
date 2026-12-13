Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201225;
	b=otBWie6jdbXJreIEcSeGidaVKruivSLIGZeqvVR2l4BAsPXzpthaxED+Xw1fhNKB7+jG
	 uokexJZeIAtxz0nubW8wsfF93VAM98NCYqFYayDoM2Gy6eCgQVcZlDvQoRVZaQM90Jvwo
	 Oaa7XHn0jm++c3jZwyfVgOq4xG2lbk5vqi/U0Zg9RpsGqpNUb/od1vuJbb5vpQeHacRyO
	 Js+e/Z7i7Bl28sSjcTgWepXPpC6YM5rk21HMzbdR50Ukys4j6C2aaMq/KVgtp6cNviIFU
	 1tCC+GJP4KfRxG7Pr7WqheOuZk7JnRK5HoNDAdkRmDLHTIRXjOZYKTjhvgLpFHJuUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hRooSQVCyG2SY0/QMWVq5Cn3LLATuqi4QJEbvdMUfIs=;
	b=PrfZOONt+5FqsShtPtCeVrz4al6z3GziN6aL2XQvb0S0oWOhzdkflJ4TSH/m8W261kMl
	 5/Y1zcJveSaw9f/5PdR+8R/FSiJz6Ul3dXGjyJWmD+fRsabG122SCFw6vJMIH8NhyPytP
	 Xc1NL4fNq4sWeQaT2e8h4bRuP9UeI7VBZUL1T3WEXin2EZKIecKXEHNGjAZvjCeK2Scr9
	 /GqrBbL9CJUebKO/TjfZMilORmOw+/zf4p8yZUIhi99fBuBF0iZYY9mXlM+kQa96Q3hk0
	 1pAd7xcuyPNV68mGxocRjamr2OPHiABjZCpa/+P0Sw4f3pTgPluD1c1RBSINhpq8zTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dO91nFqI;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD78606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dO91nFqI
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04e3bf46dso22421365ad.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201224; x=1797806024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRooSQVCyG2SY0/QMWVq5Cn3LLATuqi4QJEbvdMUfIs=;
        b=dO91nFqI//YJQcZw8EEhZ6k42kNzbnTm1BXfbLNPso6paNdSGJPGTAQFqJwftuTeK+
         Vcrvcs/Be9VaV5chk5mEdYgg5Odqcj15GmlxA6oH7VpFO67zvghoY/lpAkpNlCYsMMza
         JK3ESoYUj5OvLWesRNc9GQpEDPZO9QAHgBxnvSVrPdGJihEBzsSuXl0A+T8VBoM9yRcc
         HSbGIgnjckmCh5LnP/ye+duMqgfHB3ZYc6gyS+bOiv1NRFdlQ2z4G8+oYG+HPk1I3agO
         9C1Yz74dUWfSqp6t0+KzK0sAZl20lfHbq+2dAi7fwE4tRijRgYq8NMYGehRPoKoIhI/s
         rfnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201224; x=1797806024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hRooSQVCyG2SY0/QMWVq5Cn3LLATuqi4QJEbvdMUfIs=;
        b=omUwrJr2BFguTJ74JN7yvKbMgXsZEot5M7ccnXLs3cA1ezNVVYrgzWdDWWlb4cCO6z
         Igtp5MquaeNi3YNGnRYlw4vPby7UsV+ZK8no8DSWoSbOZ29IZoA0v3ge3Xeid5YzFGua
         ki6iDZWpPfXFGa+kbDQWxHR9zaR6GxTuWpFKoBAzEXqsjxHLjUl30YLIdts0QTj1HVSx
         qLPGNnt0umNatTYUvRWHLyrcB3vOrshvXXwDOBZ0jTQjPY8omTe7UaodJR+gttpxcnF4
         C9psbG+Jg1cSBW0pjjD4yDBbfr+59el2ZyE0WjisLeXuEpAZKe412lqB8G6ETFaJQPU4
         lxJA==
X-Gm-Message-State: AB4q+uGbkcg9yY1hBvKM3WyO97of11EvptUYTnY+/73cH6llMguTC7Nl
	UgykBAK8IdU2HoPsTy2wXrCk6jjyN9ulBKGPXGByZzRU219OoqJX4LKMosbiIw==
X-Gm-Gg: AZFdTZcjs1+oJ+WhdPc6voo56noy1cmUpfUvUB52qvdc2wSIrXAw4F4BWR1codpjQBx
	O13jTSbn2FOjVgXppf2Pfoj71G9zZososOFkSv8BR5tge7AolDBJes5SgnWKdnj440UZPfmsNVd
	cPcL9japWNKsM4THHv5reFpohOYHDMeRG4PUjMxXZu8sPnacnNAihCc0eDyceBTc/xHv/Cv1bQI
	Uf3SY0ERcatGVnxOu2Lawd43LFDcL0D8yJt/I/kCS6oZCAXcTEi7+9H8Hw30NSvHAnedHHcurvC
	VTz7nm0vPJr+Y7vH+yITp6iLN3Yrt/UxARye0KXZD6LYdAnTwyYrFutEf0baJXHHZFi4cC/axAg
	hxa79eRn77qAtCO0YTCtnVmE8/C3caGk7wmI56GjpDvdXsTLSB1+GfMi5A6qPngnWgl6DBQdId4
	ZIRJgRiJ7kLNLIh5gPfLOBICLaTgr5iYE6oyXt7PFafRTSDSMf979RWt8HCbG0TXXvqCZ94po/K
	sunsMFu2i6mF3KLn9yZHkYttVFtsmbt8LTpuHX/vesc7XV98C3E8KhBlIPYQMVWCVLXR9N+g4pu
	6uQ+jLUuuFxqos9aIp2kdjJNjZ/FABpgT4gD3jDiaHeBUfx7Nn3bQvLcY8iY36rhRTlMxe5UQvv
	eK+yV/fQQnsJyPaozUFq9vVI891p6E0eMibWn2wTYxdMSRZi8V0sUCjfOG5QUsnr6bIxzqBqgBA
	==
X-Received: by 2002:a17:902:ce8e:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f4a9515e0emr37441765ad.22.1797201224447;
        Sun, 13 Dec 2026 14:33:44 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm23368295ad.74.2026.12.13.14.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:33:44 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 22/22] resolve_btfids: Add more functions to the fmod_ret deny list
Date: Sun, 13 Dec 2026 22:31:26 +0000
Message-ID: <20261213223126.3689016-23-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

The rules still miss some unsafe skips:

  skip bio_split()
    -> xlog_write_iclog() oopses (a real call cannot fail there)

  skip page_cache_pipe_buf_confirm() with -ENODATA
    -> an overlayfs copy-up succeeds, but the file has only zeroes

  skip aa_path_name()
    -> an unconfined task runs a binary without its AppArmor profile

Add 69 functions whose skip caused damage in a VM:

  crash                     17
  hang                      21
  lost or wrong data        15
  bypassed security check    9
  leak                       7

Add 37 more functions that were found by reading the code. Examples:

 - Variants of listed functions, such as find_inode_fast().
 - Functions whose result a different module ignores, such as
   drm_connector_init().

The list is still not complete.

This removes 103 of 16359 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_deny.list | 158 +++++++++++++++++++++
 1 file changed, 158 insertions(+)

diff --git a/tools/bpf/resolve_btfids/fmodret_deny.list b/tools/bpf/resolve_btfids/fmodret_deny.list
index 386ea07fa513..5a775f7ec564 100644
--- a/tools/bpf/resolve_btfids/fmodret_deny.list
+++ b/tools/bpf/resolve_btfids/fmodret_deny.list
@@ -11,9 +11,35 @@ aarch64_insn_patch_text_nosync
 aarch64_insn_read
 aarch64_insn_write
 
+# arch/x86/pci
+pci_conf1_read
+pci_conf1_write
+pci_conf2_read
+pci_conf2_write
+pci_mmcfg_read
+pci_mmcfg_read_numachip
+pci_mmcfg_write
+pci_mmcfg_write_numachip
+
+# block
+bfq_init_queue
+bio_split
+blk_mq_init_sched
+blkcg_activate_policy
+dd_init_sched
+elevator_switch
+kyber_init_hctx
+
 # crypto
 crypto_skcipher_setkey
 
+# drivers/gpu/drm
+__drm_crtc_init_with_planes
+__drm_encoder_init
+__drm_universal_plane_init
+drm_connector_init
+drm_connector_init_with_ddc
+
 # drivers/infiniband/core
 cma_netdev_callback
 ib_del_sub_device_and_put
@@ -21,63 +47,150 @@ ib_device_set_netns_put
 
 # drivers/md
 dm_io
+dm_prepare_ioctl
 
 # drivers/net
 __veth_napi_enable_range
 geneve_fill_info
+tun_xdp
+veth_xdp
+virtnet_xdp
+
+# drivers/net/bonding
+bond_xdp
 
 # drivers/net/ipvlan
 ipvlan_nl_fillinfo
 
 # drivers/net/netdevsim
+nsim_bpf
 nsim_vlan_rx_kill_vid
 
+# drivers/scsi
+scsi_dh_attached_handler_name
+
+# drivers/tty
+tty_ldisc_failto
+
+# drivers/virtio
+virtio_device_reset_prepare
+
 # fs
 __d_obtain_alias
+__d_path
+__vfs_removexattr
 block_page_mkwrite
+bmap
+d_absolute_path
+do_dup2
+find_inode
+find_inode_fast
+generic_setlease
 get_anon_bdev
+insert_inode_locked
 insert_inode_locked4
+kernel_setlease
+lease_modify
 lock_two_directories
+lookup_noperm_positive_unlocked
+lookup_one_positive_unlocked
+page_cache_pipe_buf_confirm
 path_umount
 pidfd_pid
 vfs_mkdir
 
 # fs/btrfs
 add_inode_ref
+add_tree_block
 alloc_workspace
+btrfs_add_swapfile_pin
+btrfs_alloc_device
 btrfs_check_leaf
 btrfs_check_node
 btrfs_compress_filemap_get_folio
 btrfs_create_io_em
 btrfs_dio_iomap_next
+btrfs_fill_inode
+btrfs_inode_delayed_dir_index_count
 btrfs_lookup_csum
 btrfs_lookup_data_extent
 btrfs_verify_level_key
+btrfs_xattr_handler_get_security
 lzo_alloc_workspace
+qgroup_rescan_init
 read_extent_buffer_to_user_nofault
 replay_one_extent
 setup_cluster_no_bitmap
 zlib_alloc_workspace
 zstd_alloc_workspace
 
+# fs/crypto
+fscrypt_get_policy
+
+# fs/ecryptfs
+ecryptfs_decode_and_decrypt_filename
+
+# fs/exportfs
+exportfs_decode_fh
+exportfs_decode_fh_raw
+
 # fs/ext4
 ext4_sync_fs
 
 # fs/f2fs
+do_convert_inline_dir
+f2fs_get_new_data_folio
 f2fs_move_inline_dirents
+f2fs_move_rehashed_dirents
+
+# fs/fuse
+fuse_chan_send_bg
+fuse_copy_fill
+fuse_dev_do_write
+fuse_dev_write
+fuse_simple_background
+fuse_xattr_get
 
 # fs/iomap
 __iomap_dio_read_simple
 
 # fs/jbd2
+do_one_pass
 jbd2__journal_start
+jbd2_journal_init_inode
 jbd2_journal_invalidate_folio
+jbd2_journal_load
+journal_init_common
+
+# fs/kernfs
+kernfs_vfs_xattr_get
 
 # fs/netfs
 netfs_wait_for_in_progress
+rolling_buffer_init
+
+# fs/nls
+utf32_to_utf8
+
+# fs/overlayfs
+ovl_fileattr_get
+ovl_real_fileattr_get
+ovl_verify_fh
 
 # fs/xfs
 xfs_iflush_cluster
+xfs_vn_setattr_size
+xlog_recover_process
+xlog_valid_rec_header
+
+# fs/xfs/libxfs
+xfs_initialize_perag
+xfs_initialize_rtgroups
+xfs_update_last_ag_size
+xfs_update_last_rtgroup_size
+
+# fs/xfs/scrub
+xchk_inode_is_allocated
 
 # io_uring
 io_recvmsg_prep
@@ -85,15 +198,28 @@ io_send_zc_prep
 io_sendmsg_prep
 
 # ipc
+compat_do_msg_fill
+do_msg_fill
 ipc_obtain_object_check
 ipc_obtain_object_idr
+msg_insert
 
 # kernel
 idle_thread_get
 tracepoint_probe_unregister
 
+# kernel/irq
+generic_handle_domain_irq
+
+# kernel/time
+posix_cpu_timer_set
+
 # lib/crypto
 __aes_preparekey
+aes_cmac_preparekey
+aes_expandkey
+aes_prepareenckey
+aes_preparekey
 aes_xts_preparekey
 
 # lib/lzo
@@ -104,17 +230,22 @@ zlib_deflate
 
 # mm
 __filemap_get_folio_mpol
+__memcg_list_lru_alloc
 copy_from_kernel_nofault
 copy_to_kernel_nofault
 filemap_read_folio
 ksm_get_folio
 sysfs_slab_add
 
+# net/8021q
+vlan_vid_add
+
 # net/core
 dev_xdp_install
 page_pool_create_percpu
 rtnetlink_put_metrics
 sk_msg_clone
+skb_copy_datagram_from_iter
 
 # net/devlink
 devlink_compat_phys_port_name_get
@@ -122,28 +253,55 @@ devlink_compat_phys_port_name_get
 # net/ipv4
 __inet_inherit_port
 fib4_rule_fill
+inet_shutdown
 
 # net/ipv6
 __ip6_del_rt
+__ip6_del_rt_siblings
 fib6_ifdown
 fib6_rule_fill
 
 # net/mpls
 mpls_ifdown
 
+# net/mptcp
+mptcp_sched_get_send
+
 # net/netfilter
+nf_flow_offload_xdp_setup
 nfnetlink_unicast
 
 # net/sched
 clsact_init
 ingress_init
 
+# net/sctp
+sctp_sendmsg_to_asoc
+
 # net/sunrpc
 rpc_malloc
 unx_lookup_cred
 
+# net/sunrpc/auth_gss
+gss_validate
+
+# net/unix
+unix_shutdown
+
+# net/xfrm
+xfrm_policy_inexact_insert
+
+# security/apparmor
+aa_path_name
+
 # security/keys
 call_sbin_request_key
+key_unlink
+keyring_preparse
+keyring_restrict
+
+# sound/core/seq
+snd_seq_kernel_client_ctl
 
 # tools/testing/selftests/bpf/test_kmods
 bpf_testmod_retval_deny_list
-- 
2.55.0

