Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192126;
	b=ZDl/xt35yxV8ALqPZWhfvfY+C7BaueY/PEbbg01kQU4hwYbBAc+Z0YWt/Wati+nZ3gLL
	 tmvuvz9Qmk6IVCeeA/dRM1igvFn4/I0Mpq62DQcc3MN7PdXbC63gDtCkn9rJ0Tf5rbwCy
	 UE7dIisY5MIyqGia+gerA2YschSnB8uaKI/gM5tIZXwQzDdADEoCamP9K7KSGsnQ6rU2h
	 9EOS13yGKZYOqeU5D8S6T3laSIGE3xXX3+kQdAvD5x9vQ5KJXLMQa2GGMhsZKVs3q9Mrb
	 uK60TqI1wAFnF+bQ4rxkN2c5SWdMLqAS23yCNkk7bpfV2tdtOHbqxbU+noT39wIKBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192126;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wV/S8fLh9r6age9Xjx9KW9ek/sitJOc3Nqte5YHQTfU=;
	b=O8qYBcbQncoOb2AE1b8ZpU3THGQdHR0wvOVtaHMyqkBoQgJlUyuTrFXJB3dngUvF+gYl
	 hnG1nDQsBD6idANo7sCP0uEUjeNSjsuTpDHvixDnm/IaUIV61cgn30S9+E1FbiS9xdk41
	 EC32AK+4MSlnBkcUu+gn+lFvwOTLVr0JQPIwBApCM5gWBf/s9jyrZWNp65preh2F6iSBP
	 RBDzIyd6H8cJB/2v+W7FJnnBdWlNryipxeTXq4BjHWBmsUgGFOzPJ+jEW3ddKh7mTM/dG
	 jzg8dgbaW0u72Cd7O7jnOKQsJU1JhU9dqxdHQutdEslZdRY7QhFy4xrXT00eHe7/Rrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWmchAtT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06585606A697
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 09:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWmchAtT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCBA11F000D9;
	Fri, 25 Dec 2026 09:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192125;
	bh=wV/S8fLh9r6age9Xjx9KW9ek/sitJOc3Nqte5YHQTfU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aWmchAtTAwQX3aUpJ49eCDyUlSnxfoj6KOC8lOltWVyY5pZfCBbPDYQhXJEiq/xoU
	 fMvVAq/GJQpuUIC97xPm8XdgXaTdUFxWsf/P7Gd3y87+eP3u6z6pwKGT5EoW7EDSmg
	 DKclGgFn2lYWay+YhZGjetBr7DkbNumNCpFucKbFjEianwvMcSfGgkijgpQbeXDElv
	 HnFgi3R95wdkyoJ1hQRYmKHhszJ0AyNHa9o9irBrxJMt6au1yZ63Gj5Eq0OmQDPQWQ
	 wY33l+vOoop2A3PAltRBv+mZwDpJVbrcem74nxahymurpjz7FLjS2xcapbFN91m0qD
	 uYX97/CJ0U10A==
Message-ID: <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
Date: Fri, 25 Dec 2026 10:48:36 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
To: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Lorenzo Stoakes
 <ljs@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Federico Di Pierro <nierro92@gmail.com>,
 Christian Brauner <brauner@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Chris Down <chris@chrisdown.name>, "kees@kernel.org" <kees@kernel.org>,
 Jann Horn <jannh@google.com>, adrian.ratiu@collabora.com
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261105102343.311331-3-jolsa@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/5/26 11:23, Jiri Olsa wrote:

Hi,

Merry Christmas.

Unfortunately Vlasta just flagged this patch to me. Next time when you mess with
GUP stuff, CC the GUP maintainer directly please. I don't have time to scan
linux-mm nowadays.

CCing Christian and Linus + a couple of other folks.

> Add sleepable kfuncs to copy data into a task's address space and to map
> or unmap private anonymous memory in the current process.
> 
> Require a usable user mm for mmap and munmap. Register the kfuncs for
> KPROBE programs and gate them on CAP_SYS_ADMIN BPF token capability and
> the BPF_WRITE_USER lockdown check.
> 
> Use FOLL_FORCE | FOLL_WRITE for task memory copies and return -EFAULT
> when a copy is incomplete.
> 
> Rename the syscall info-copy helper to bpf_copy_to_user_buf to avoid
> the name collision.
> 
> Assisted-by: Codex:GPT-6
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> ---
>  Documentation/bpf/kfuncs.rst |  17 ++++++
>  kernel/bpf/helpers.c         | 107 +++++++++++++++++++++++++++++++++++
>  kernel/bpf/syscall.c         |  10 ++--
>  3 files changed, 129 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
> index 4f8dd7c1d785..81686d556f58 100644
> --- a/Documentation/bpf/kfuncs.rst
> +++ b/Documentation/bpf/kfuncs.rst
> @@ -976,3 +976,20 @@ the verifier. bpf_cgroup_ancestor() can be used as follows:
>  BPF provides a set of kfuncs that can be used to query, allocate, mutate, and
>  destroy struct cpumask * objects. Please refer to :ref:`cpumasks-header-label`
>  for more details.
> +
> +4.4 User memory kfuncs
> +----------------------
> +
> +The user memory kfuncs operate on the current process's address space.
> +``bpf_copy_to_user()`` writes to this address space, including private mappings
> +that are not writable. A partial copy is not rolled back if it faults.
> +
> +``bpf_user_anon_mmap()`` and ``bpf_user_munmap()`` create and remove mappings
> +by calling the kernel's mapping functions directly rather than issuing
> +``mmap(2)`` or ``munmap(2)`` syscalls. As a result, seccomp filters do not
> +mediate these mapping operations. A seccomp filter can still allow or deny the
> +syscall that triggers a BPF program, but it cannot separately filter the
> +mapping performed by these kfuncs.
> +
> +.. kernel-doc:: kernel/bpf/helpers.c
> +   :identifiers: bpf_copy_to_user bpf_user_anon_mmap bpf_user_munmap
> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> index 6788489a2608..937a0d7d6839 100644
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c
> @@ -29,6 +29,9 @@
>  #include <linux/task_work.h>
>  #include <linux/irq_work.h>
>  #include <linux/buildid.h>
> +#include <linux/mm.h>
> +#include <linux/mman.h>
> +#include <linux/limits.h>
>  
>  #include "../../lib/kstrtox.h"
>  
> @@ -3768,6 +3771,88 @@ __bpf_kfunc int bpf_copy_from_user_mm(void *dst, u32 dst__sz,
>  	return ret;
>  }
>  
> +/**
> + * bpf_copy_to_user() - Copy data to the current task's address space
> + * @unsafe_ptr__ign: Destination address in the current task's address space
> + * @src:     Source address, in kernel space
> + * @src__sz: Number of bytes to copy
> + * @flags:   Reserved for future use; must be zero
> + *
> + * Faults in the destination and writes the way ptrace(PTRACE_POKETEXT) does:
> + * a private mapping doesn't have to be writable. A partial copy is not undone,
> + * the bytes before the fault stay written.
> + *
> + * The caller must coordinate with other threads so they do not execute the
> + * destination range while it is being modified, and ensure execution begins
> + * only after the copy completes.
> + *
> + * Return: 0 on success, -EINVAL if @flags is non-zero, or -EFAULT if the copy
> + * fails or is partial.
> + */
> +__bpf_kfunc int bpf_copy_to_user(void __user *unsafe_ptr__ign, const void *src,
> +				 u32 src__sz, u64 flags)
> +{
> +	int ret;
> +
> +	if (unlikely(flags))
> +		return -EINVAL;
> +	if (unlikely(src__sz > S32_MAX))
> +		return -EINVAL;
> +	if (unlikely(!src__sz))
> +		return 0;
> +	ret = access_process_vm(current, (unsigned long)unsafe_ptr__ign, (void *)src,
> +				src__sz, FOLL_FORCE | FOLL_WRITE);

We really have to be careful with FOLL_FORCE, as it is for ptrace or other
similar valid core mechanisms (uprobe, dumping, population) only. Now you add a
similar ptrace-like access mechanisms, which is not ok.

I discussed that a while ago [1] with Linus, where I proposed to call it
FOLL_PTRACE, but we couldn't rename it back then because we had other users
remaining. Fortunately some of them are gone:

cd57e443831d8 exec: Remove FOLL_FORCE for stack setup
667866c2ec72f mm/util: drop FOLL_FORCE from get_cmdline()

The latter went in just now.

We have two offenders left in the tree (besides the new bpf stuff that got
merged without an MM ack):

arch/mips/math-emu/dsemul.c
security/tomoyo/domain.c

Chris has a patch to remove the latter pending. I don't quite care about MIPS.

NAK to the usage here, please send a patch to remove FOLL_FORCE usage for 7.5.

There is very good reason why we added the CONFIG_PROC_MEM_FORCE_*,
proc_mem.force_override=, and security_mem_foll_force machinery that you just
bypass entirely.

[1] https://lore.kernel.org/all/20221116102659.70287-21-david@redhat.com/

-- 
Cheers,

David
